"""Spanish tenders from the open data of the Plataforma de Contratación del Sector Público (PLACSP, Ministerio de Hacienda).

Two ATOM chains with CODICE entries (docs/spanien.md): 643 = tenders of the buyer profiles hosted on PLACSP, 1044 = regional
platforms aggregated into PLACSP (Andalucía, Madrid, País Vasco, Galicia, Cataluña …), both without minor contracts.
Each file lists up to 500 changes, newest first, and links the next (older) file with <link rel="next">.

Why we read them although robots.txt of the platform disallows everything: on 14.12.2026 the Ministerio de Hacienda answered
our request in writing that the ATOM syndication files are "el mecanismo previsto para la reutilización automatizada de la
información" and that automated processes should use them (and the document links in them) instead of the detail pages.
So we read only the ATOM files, never detail pages or documents, once per run and only back to the last change already
read (last archived file in jarvis_intern.quellen_stand), with a pause between files and a User-Agent naming us and a contact.
Licence (Aviso legal Hacienda): reuse incl. commercial use; cite "Origen de los datos: Ministerio de Hacienda" with the date
of the last update, do not alter the content, no impression of official involvement.

Kept: status PUB (open for tenders), deadline not passed, procedures open to the market. Catalan notices come complete from
katalonien.py (Generalitat open data, with descriptions and lots) and are skipped here.
Usage (test, no database): python3 alarm/placsp.py [file.atom ...]
"""
import json
import re
import sys
import time
import urllib.request
import xml.etree.ElementTree as ET
from datetime import date, datetime, timedelta, timezone

UA = {"User-Agent": "JarvisAlarm/0.1 (WP Digital Ranger; kontakt@wpdigitalranger.com)", "Accept": "application/atom+xml"}
FEEDS = {
    "643": "https://contrataciondelsectorpublico.gob.es/sindicacion/sindicacion_643/licitacionesPerfilesContratanteCompleto3.atom",
    "1044": "https://contrataciondelsectorpublico.gob.es/sindicacion/sindicacion_1044/PlataformasAgregadasSinMenores.atom",
}
PRAEFIX = {"643": "placsp-", "1044": "placsp-ag-"}
QUELLE = "Origen de los datos: Ministerio de Hacienda – Plataforma de Contratación del Sector Público"
MAX_DATEIEN = 40          # per feed and run (one file ≈ 500 changes ≈ 15 MB; a weekday has about 10)
ERSTER_LAUF_TAGE = 3      # without a merkpunkt read only this far back
PAUSE = 2                 # seconds between two files
AKTIV = True              # Hacienda's written answer 14.12.2026, decision Benjamin 14.12.2026 (docs/spanien.md)
# ProcedureCode (SyndicationTenderingProcessCode): 3 negotiated without publicity, 6 minor contract, 7/11/12 call-offs from
# framework agreements, innovation partnerships or dynamic systems: not open to the market.
GESCHLOSSEN = {"3", "6", "7", "11", "12"}
KATALONIEN_PLZ = ("08", "17", "25", "43")
NACH_FRIST_TAGE = 7       # rows of tenders whose deadline passed are dropped after this many days (keeps the database small)
try:
    from pathlib import Path
    COMUNIDADES = json.loads((Path(__file__).parent / "comunidades.json").read_text(encoding="utf-8"))
except OSError:
    COMUNIDADES = {}

NS = {
    "a": "http://www.w3.org/2005/Atom",
    "cbc": "urn:dgpe:names:draft:codice:schema:xsd:CommonBasicComponents-2",
    "cac": "urn:dgpe:names:draft:codice:schema:xsd:CommonAggregateComponents-2",
    "pe": "urn:dgpe:names:draft:codice-place-ext:schema:xsd:CommonAggregateComponents-2",
    "pb": "urn:dgpe:names:draft:codice-place-ext:schema:xsd:CommonBasicComponents-2",
    "at": "http://purl.org/atompub/tombstones/1.0",
}


def _text(e, pfad: str) -> str:
    x = e.find(pfad, NS) if e is not None else None
    return (x.text or "").strip() if x is not None and x.text else ""


def _zeit(wert: str) -> datetime | None:
    try:
        return datetime.fromisoformat(wert.replace("Z", "+00:00"))
    except ValueError:
        return None


def _madrid(tag: str, uhrzeit: str) -> str:
    """Deadline date + time of the platform (local time Madrid, CET/CEST by EU rule)."""
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", tag):
        return ""
    u = uhrzeit[:8] if re.fullmatch(r"\d{2}:\d{2}(:\d{2})?.*", uhrzeit) else "23:59:00"
    u = u if len(u) == 8 else u[:5] + ":00"
    j = int(tag[:4])
    beginn = max(date(j, 3, d) for d in range(25, 32) if date(j, 3, d).weekday() == 6)
    ende = max(date(j, 10, d) for d in range(25, 32) if date(j, 10, d).weekday() == 6)
    return f"{tag}T{u}" + ("+02:00" if beginn <= date.fromisoformat(tag) < ende else "+01:00")


def eintrag(e, feed: str) -> dict:
    """Facts of one ATOM entry (CODICE ContractFolderStatus)."""
    s = e.find("pe:ContractFolderStatus", NS)
    partei = s.find("pe:LocatedContractingParty/cac:Party", NS) if s is not None else None
    projekt = s.find("cac:ProcurementProject", NS) if s is not None else None
    ort = projekt.find("cac:RealizedLocation", NS) if projekt is not None else None
    frist = s.find("cac:TenderingProcess/cac:TenderSubmissionDeadlinePeriod", NS) if s is not None else None
    cpv = [c.text.strip() for c in (s.iter(f"{{{NS['cbc']}}}ItemClassificationCode") if s is not None else []) if c.text and re.fullmatch(r"\d{8}", c.text.strip())]
    daten = {}
    for v in (s.findall("pe:ValidNoticeInfo", NS) if s is not None else []):
        typ, d = _text(v, "pb:NoticeTypeCode"), _text(v, "pe:AdditionalPublicationStatus/pe:AdditionalPublicationDocumentReference/cbc:IssueDate")
        if re.fullmatch(r"\d{4}-\d{2}-\d{2}", d):
            daten.setdefault(typ, []).append(d)
    nuts = _text(ort, "cbc:CountrySubentityCode")
    link = ""
    for l in e.findall("a:link", NS):
        if (l.get("href") or "").startswith("https://"):
            link = l.get("href")
            break
    return {
        "id": PRAEFIX[feed] + _text(e, "a:id").rstrip("/").rsplit("/", 1)[-1],
        "geaendert": _text(e, "a:updated"),
        "titel": _text(e, "a:title") or _text(projekt, "cbc:Name"),
        "status": _text(s, "pb:ContractFolderStatusCode"),
        "verfahren": _text(s, "cac:TenderingProcess/cbc:ProcedureCode"),
        "art": _text(projekt, "cbc:TypeCode"),
        "auftraggeber": _text(partei, "cac:PartyName/cbc:Name"),
        "plz_auftraggeber": _text(partei, "cac:PostalAddress/cbc:PostalZone"),
        "ort": _text(ort, "cbc:CountrySubentity") or _text(partei, "cac:PostalAddress/cbc:CityName") or COMUNIDADES.get(nuts[:4], ""),
        "nuts": nuts if re.fullmatch(r"ES[0-9A-Z]{1,3}", nuts) else "",
        "cpv": list(dict.fromkeys(cpv)),
        "wert": _text(projekt, "cac:BudgetAmount/cbc:EstimatedOverallContractAmount") or _text(projekt, "cac:BudgetAmount/cbc:TaxExclusiveAmount"),
        "frist": _madrid(_text(frist, "cbc:EndDate"), _text(frist, "cbc:EndTime")) if frist is not None else "",
        "veroeffentlicht": min(daten.get("DOC_CN") or [d for v in daten.values() for d in v] or [_text(e, "a:updated")[:10]]),
        "link": link,
    }


def datei_lesen(inhalt: bytes, feed: str) -> tuple[list[dict], list[str], str, datetime | None]:
    """Entries, ids of deleted entries, link of the next (older) file and the oldest change in this file."""
    wurzel = ET.fromstring(inhalt)
    eintraege = [eintrag(e, feed) for e in wurzel.findall("a:entry", NS)]
    weg = [PRAEFIX[feed] + (d.get("ref") or "").rstrip("/").rsplit("/", 1)[-1] for d in wurzel.findall("at:deleted-entry", NS)]
    weiter = next((l.get("href") for l in wurzel.findall("a:link", NS) if l.get("rel") == "next"), "")
    zeiten = [z for z in (_zeit(x["geaendert"]) for x in eintraege) if z]
    zeiten += [z for z in (_zeit(d.get("when") or "") for d in wurzel.findall("at:deleted-entry", NS)) if z]
    return eintraege, weg, weiter, min(zeiten) if zeiten else None


def katalanisch(a: dict) -> bool:
    return a["nuts"].startswith("ES51") or (not a["nuts"] and a["plz_auftraggeber"][:2] in KATALONIEN_PLZ)


def offen(a: dict, jetzt: datetime | None = None) -> bool:
    if a["status"] != "PUB" or a["verfahren"] in GESCHLOSSEN or not a["titel"] or not a["link"]:
        return False
    f = _zeit(a["frist"]) if a["frist"] else None
    return f is None or f > (jetzt or datetime.now(timezone.utc))


def _holen(url: str, versuche: int = 3) -> bytes:
    for i in range(versuche):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=180) as r:
                return r.read()
        except Exception:  # noqa: BLE001
            if i == versuche - 1:
                raise
            time.sleep(10 * (i + 1))
    return b""


def kette(feed: str, bis_datei: str | None, bis: datetime, max_dateien: int = MAX_DATEIEN, ergebnis: dict | None = None):
    """Files of one feed from the newest back to the last archived file already read (`bis_datei`).

    The newest file (the feed URL) grows until it holds 500 changes and is then archived under a name with a time stamp;
    archived files do not change. So the head is read every time and the chain only back to the archived file read last
    time. Entry time stamps cannot be used for this: the aggregated platforms (1044) deliver changes days later with the
    original time. Without a stored file (first run) the chain is read back to the time `bis`."""
    url, erg = FEEDS[feed], ergebnis if ergebnis is not None else {}
    for n in range(max_dateien):
        if not url.startswith("https://") or (bis_datei and url == bis_datei):
            return
        if n:
            time.sleep(PAUSE)
        eintraege, weg, weiter, aeltester = datei_lesen(_holen(url), feed)
        weiter = weiter.replace("http://", "https://", 1)
        if n == 0:
            erg["datei"] = weiter  # newest archived file: next time the chain stops there
        erg["dateien"] = n + 1
        yield eintraege, weg
        if not bis_datei and aeltester is not None and aeltester <= bis:
            return
        url = weiter
    print(f"PLACSP {feed}: nach {max_dateien} Dateien abgebrochen (Lücke)")


def auswerten(dateien) -> tuple[dict[str, dict], set[str], datetime | None]:
    """Newest state per tender (files come newest first): open ones to keep, ids to remove (closed, cancelled, deleted)."""
    gesehen, behalten, entfernen, neuester = set(), {}, set(), None
    for eintraege, weg in dateien:
        for i in weg:
            if i not in gesehen:
                gesehen.add(i)
                entfernen.add(i)
        for a in eintraege:
            z = _zeit(a["geaendert"])
            if z and (neuester is None or z > neuester):
                neuester = z
            if a["id"] in gesehen:
                continue
            gesehen.add(a["id"])
            if offen(a) and not katalanisch(a):
                behalten[a["id"]] = a
            else:
                entfernen.add(a["id"])
    return behalten, entfernen, neuester


def zeile(a: dict) -> tuple:
    """Row for jarvis_intern.ausland_avis (same columns as the Polish, Catalan and Italian rows)."""
    region = " ".join(filter(None, [a["ort"], f"({a['nuts']})" if a["nuts"] else ""]))
    return ("es", a["id"][:120], a["veroeffentlicht"], a["titel"][:1000], a["auftraggeber"][:500], region[:120], a["cpv"],
            a["frist"] or None, a["link"][:500])


def aktualisieren(con) -> int:
    """Read both feeds back to the last merkpunkt, store open tenders, drop closed ones. Returns the number of stored rows."""
    gespeichert = 0
    for feed in FEEDS:
        quelle = f"placsp-{feed}"
        r = con.execute("select merkpunkt, datei from jarvis_intern.quellen_stand where quelle = %s", (quelle,)).fetchone()
        bis = r[0] if r and r[0] else datetime.now(timezone.utc) - timedelta(days=ERSTER_LAUF_TAGE)
        con.commit()  # no open transaction while the files are downloaded
        erg: dict = {}
        behalten, entfernen, neuester = auswerten(kette(feed, r[1] if r else None, bis, ergebnis=erg))
        with con.cursor() as cur:
            if behalten:
                cur.executemany("""insert into jarvis_intern.ausland_avis (land, id, publication, titel, auftraggeber, region, cpv, frist, link)
                    values (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                    on conflict (land, id) do update set publication = excluded.publication, titel = excluded.titel, auftraggeber = excluded.auftraggeber,
                      region = excluded.region, cpv = excluded.cpv, frist = excluded.frist, link = excluded.link, abgerufen = now()""",
                                [zeile(a) for a in behalten.values()])
            if entfernen - set(behalten):
                cur.execute("delete from jarvis_intern.ausland_avis where land = 'es' and id = any(%s)", (sorted(entfernen - set(behalten)),))
            cur.execute("""delete from jarvis_intern.ausland_avis where land = 'es' and id like 'placsp-%%' and frist < now() - make_interval(days => %s)""",
                        (NACH_FRIST_TAGE,))
            cur.execute("""insert into jarvis_intern.quellen_stand (quelle, merkpunkt, datei, stand) values (%s, %s, %s, now())
                on conflict (quelle) do update set merkpunkt = greatest(jarvis_intern.quellen_stand.merkpunkt, excluded.merkpunkt),
                  datei = coalesce(excluded.datei, jarvis_intern.quellen_stand.datei), stand = now()""",
                        (quelle, neuester or bis, (erg.get("datei") or None) and erg["datei"][:500]))
        con.commit()
        gespeichert += len(behalten)
        print(f"PLACSP {feed}: {erg.get('dateien', 0)} Dateien, {len(behalten)} offene Ausschreibungen gespeichert, {len(entfernen)} geschlossen/entfernt, "
              f"neueste Änderung {neuester or bis:%d.%m. %H:%M}")
    return gespeichert


def frisch(con) -> bool:
    """Both feeds read within the last two days: then Spain comes from PLACSP and TED copies are not needed."""
    n = con.execute("""select count(*) from jarvis_intern.quellen_stand
        where quelle in ('placsp-643', 'placsp-1044') and stand > now() - interval '2 days'""").fetchone()[0]
    return n == 2


def als_release(z: tuple) -> dict:
    """Release (OCDS-like, as TED/BOAMP) from a stored row (id, publication, titel, auftraggeber, region, cpv, frist, link)."""
    rid, tag, titel, auftraggeber, region, cpv, frist, link = z
    tag = tag.isoformat() if hasattr(tag, "isoformat") else str(tag)
    frist = frist.isoformat() if hasattr(frist, "isoformat") else (frist or "")
    return {
        "ocid": rid,
        "id": rid,
        "date": tag,
        "tag": ["tender"],
        "tender": {
            "title": titel,
            "description": f"{auftraggeber} · {region}".strip(" ·")[:4000],
            "items": [{"classification": {"scheme": "CPV", "id": c}} for c in cpv or []] + [{"deliveryLocation": {"description": ", ".join(filter(None, [region, "España"]))}}],
            "tenderPeriod": {"endDate": frist} if frist else {},
            "documents": [{"url": link}],
        },
        "buyer": {"name": auftraggeber, "address": {"countryName": "Spanien", "locality": region}},
        "_land": "ESP",
        "_quelle": "PLACSP",
    }


_bereit: bool | None = None


def vorbereiten() -> bool:
    """Once per alarm run: read the feeds incrementally; True when PLACSP is current (TED copies of Spain can be dropped)."""
    global _bereit
    if _bereit is None:
        _bereit = False
        if AKTIV:
            try:
                from profile_db import verbinden
                with verbinden() as con:
                    aktualisieren(con)
                    _bereit = frisch(con)
            except Exception as e:  # noqa: BLE001 – an outage must not stop the alarm; TED stays the fallback
                print(f"PLACSP nicht erreichbar: {type(e).__name__}")
    return _bereit


def releases(tag: str) -> list[dict]:
    """Open Spanish tenders (outside Catalonia) published on this day or the two days before.

    The platform writes its files once or twice a day, so notices of the evening only arrive the next day; the window keeps
    them from being missed. Notices already rated are cached by the alarm (same release → no new rating)."""
    if not vorbereiten():
        return []
    try:
        from profile_db import verbinden
        with verbinden() as con:
            zeilen = con.execute("""select id, publication, titel, auftraggeber, region, cpv, frist, link from jarvis_intern.ausland_avis
                where land = 'es' and id like 'placsp-%%' and publication between %s::date - 2 and %s::date
                  and (frist is null or frist > now()) order by publication desc, id""", (tag, tag)).fetchall()
        return [als_release(z) for z in zeilen]
    except Exception as e:  # noqa: BLE001
        print(f"PLACSP-Bestand nicht lesbar ({tag}): {type(e).__name__}")
        return []


if __name__ == "__main__":
    for pfad in sys.argv[1:]:
        feed = "1044" if "1044" in pfad or "Agregadas" in pfad else "643"
        with open(pfad, "rb") as f:
            eintraege, weg, weiter, aeltester = datei_lesen(f.read(), feed)
        b, e, n = auswerten([(eintraege, weg)])
        print(f"{pfad}: {len(eintraege)} Einträge, {len(weg)} gelöscht, offen {len(b)}, geschlossen/entfernt {len(e)}, ältester {aeltester}")
        for a in list(b.values())[:2]:
            print(" ", zeile(a))
