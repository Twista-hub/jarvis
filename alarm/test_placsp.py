"""PLACSP (Spain): ATOM entries, open/closed, Catalonia skipped, merkpunkt, release format and region filter."""
import sys
import unittest
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import placsp  # noqa: E402
from profile_db import aus_db, im_suchgebiet  # noqa: E402


def eintrag(nr: str, status: str = "PUB", nuts: str = "ES431", plz: str = "06400", frist: str = "2099-01-15", verfahren: str = "1",
            geaendert: str = "2026-12-13T19:58:49.911+01:00", link: str = "https://contrataciondelestado.es/wps/poc?uri=deeplink:detalle_licitacion&amp;idEvl=x") -> str:
    return f"""<entry><id>https://contrataciondelestado.es/sindicacion/licitacionesPerfilContratante/{nr}</id>
  <link href="{link}"/><title>Limpieza de edificios municipales {nr}</title><updated>{geaendert}</updated>
  <cac-place-ext:ContractFolderStatus>
    <cbc-place-ext:ContractFolderStatusCode>{status}</cbc-place-ext:ContractFolderStatusCode>
    <cac-place-ext:LocatedContractingParty><cac:Party><cac:PartyName><cbc:Name>Ayuntamiento de Don Benito</cbc:Name></cac:PartyName>
      <cac:PostalAddress><cbc:CityName>Don Benito</cbc:CityName><cbc:PostalZone>{plz}</cbc:PostalZone></cac:PostalAddress></cac:Party></cac-place-ext:LocatedContractingParty>
    <cac:ProcurementProject><cbc:Name>Limpieza</cbc:Name><cbc:TypeCode>2</cbc:TypeCode>
      <cac:BudgetAmount><cbc:EstimatedOverallContractAmount currencyID="EUR">270000</cbc:EstimatedOverallContractAmount></cac:BudgetAmount>
      <cac:RequiredCommodityClassification><cbc:ItemClassificationCode>90911200</cbc:ItemClassificationCode></cac:RequiredCommodityClassification>
      <cac:RealizedLocation><cbc:CountrySubentity>Badajoz</cbc:CountrySubentity><cbc:CountrySubentityCode>{nuts}</cbc:CountrySubentityCode></cac:RealizedLocation>
    </cac:ProcurementProject>
    <cac:TenderingProcess><cbc:ProcedureCode>{verfahren}</cbc:ProcedureCode>
      <cac:TenderSubmissionDeadlinePeriod><cbc:EndDate>{frist}</cbc:EndDate><cbc:EndTime>14:00:00</cbc:EndTime></cac:TenderSubmissionDeadlinePeriod></cac:TenderingProcess>
    <cac-place-ext:ValidNoticeInfo><cbc-place-ext:NoticeTypeCode>DOC_CN</cbc-place-ext:NoticeTypeCode>
      <cac-place-ext:AdditionalPublicationStatus><cac-place-ext:AdditionalPublicationDocumentReference><cbc:IssueDate>2026-12-13</cbc:IssueDate>
      </cac-place-ext:AdditionalPublicationDocumentReference></cac-place-ext:AdditionalPublicationStatus></cac-place-ext:ValidNoticeInfo>
  </cac-place-ext:ContractFolderStatus></entry>"""


def datei(*eintraege: str, geloescht: str = "") -> bytes:
    return f"""<?xml version="1.0" encoding="UTF-8"?><feed xmlns="http://www.w3.org/2005/Atom"
  xmlns:cbc="urn:dgpe:names:draft:codice:schema:xsd:CommonBasicComponents-2" xmlns:cac="urn:dgpe:names:draft:codice:schema:xsd:CommonAggregateComponents-2"
  xmlns:cac-place-ext="urn:dgpe:names:draft:codice-place-ext:schema:xsd:CommonAggregateComponents-2"
  xmlns:cbc-place-ext="urn:dgpe:names:draft:codice-place-ext:schema:xsd:CommonBasicComponents-2" xmlns:at="http://purl.org/atompub/tombstones/1.0">
  <link href="https://contrataciondelestado.es/sindicacion/sindicacion_643/x_20261212_200234.atom" rel="next"/>
  {geloescht}{"".join(eintraege)}</feed>""".encode()


class PlacspTest(unittest.TestCase):
    def test_eintrag_lesen(self):
        eintraege, weg, weiter, aeltester = placsp.datei_lesen(datei(eintrag("1")), "643")
        a = eintraege[0]
        self.assertEqual(a["id"], "placsp-1")
        self.assertEqual((a["status"], a["nuts"], a["cpv"], a["veroeffentlicht"]), ("PUB", "ES431", ["90911200"], "2026-12-13"))
        self.assertEqual(a["frist"], "2099-01-15T14:00:00+01:00")
        self.assertEqual(a["link"], "https://contrataciondelestado.es/wps/poc?uri=deeplink:detalle_licitacion&idEvl=x")
        self.assertTrue(weiter.endswith("_20261212_200234.atom"))
        self.assertEqual(aeltester, datetime(2026, 12, 13, 18, 58, 49, 911000, tzinfo=timezone.utc))

    def test_sommerzeit(self):
        self.assertEqual(placsp._madrid("2027-07-01", "10:00"), "2027-07-01T10:00:00+02:00")
        self.assertEqual(placsp._madrid("2027-03-27", ""), "2027-03-27T23:59:00+01:00")

    def test_offen_geschlossen_katalonien(self):
        dateien = [placsp.datei_lesen(datei(
            eintrag("1"), eintrag("2", status="EV"), eintrag("3", nuts="ES511"), eintrag("4", nuts="", plz="08001"),
            eintrag("5", verfahren="3"), eintrag("6", frist="2020-01-01"), eintrag("7", link="http://unsicher.example/x"),
            geloescht='<at:deleted-entry ref="https://contrataciondelestado.es/sindicacion/licitacionesPerfilContratante/8" when="2026-12-13T10:00:00+01:00"/>'),
            "643")[:2]]
        behalten, entfernen, neuester = placsp.auswerten(dateien)
        self.assertEqual(sorted(behalten), ["placsp-1"])
        self.assertEqual(entfernen, {f"placsp-{i}" for i in range(2, 9)})
        self.assertEqual(neuester.date().isoformat(), "2026-12-13")

    def test_neuester_stand_zaehlt(self):
        neu = placsp.datei_lesen(datei(eintrag("1", status="EV", geaendert="2026-12-13T20:00:00+01:00")), "643")[:2]
        alt = placsp.datei_lesen(datei(eintrag("1", geaendert="2026-12-12T10:00:00+01:00"), eintrag("9", geaendert="2026-12-01T10:00:00+01:00")), "643")[:2]
        behalten, entfernen, _ = placsp.auswerten([neu, alt])
        self.assertEqual(sorted(behalten), ["placsp-9"])  # late changes with old time stamps count as well (1044)
        self.assertEqual(entfernen, {"placsp-1"})

    def test_kette_stoppt_an_gelesener_datei(self):
        dateien = {placsp.FEEDS["643"]: datei(eintrag("1")).replace(b"x_20261212_200234", b"a_2"),
                   "https://contrataciondelestado.es/sindicacion/sindicacion_643/a_2.atom": datei(eintrag("2")).replace(b"x_20261212_200234", b"a_1"),
                   "https://contrataciondelestado.es/sindicacion/sindicacion_643/a_1.atom": datei(eintrag("3"))}
        alt_holen, alt_pause = placsp._holen, placsp.PAUSE
        placsp._holen, placsp.PAUSE = (lambda url: dateien[url]), 0
        try:
            erg: dict = {}
            gelesen = list(placsp.kette("643", "https://contrataciondelestado.es/sindicacion/sindicacion_643/a_1.atom", datetime(2000, 1, 1, tzinfo=timezone.utc), ergebnis=erg))
            self.assertEqual([e[0]["id"] for e, _ in gelesen], ["placsp-1", "placsp-2"])
            self.assertEqual(erg, {"datei": "https://contrataciondelestado.es/sindicacion/sindicacion_643/a_2.atom", "dateien": 2})
            erg = {}  # first run: back to the time limit (the head already reaches back far enough here)
            gelesen = list(placsp.kette("643", None, datetime(2026, 12, 14, tzinfo=timezone.utc), ergebnis=erg))
            self.assertEqual(erg["dateien"], 1)
        finally:
            placsp._holen, placsp.PAUSE = alt_holen, alt_pause

    def test_aggregierte_plattformen_eigene_ids(self):
        a = placsp.datei_lesen(datei(eintrag("5", nuts="ES618")), "1044")[0][0]
        self.assertEqual(a["id"], "placsp-ag-5")

    def test_release_und_region(self):
        a = placsp.datei_lesen(datei(eintrag("1")), "643")[0][0]
        z = placsp.zeile(a)
        self.assertEqual(z[0:3], ("es", "placsp-1", "2026-12-13"))
        self.assertEqual(z[5], "Badajoz (ES431)")
        rel = placsp.als_release(z[1:])
        self.assertEqual(rel["_land"], "ESP")
        self.assertEqual(rel["_quelle"], "PLACSP")
        self.assertEqual(rel["tender"]["tenderPeriod"]["endDate"], "2099-01-15T14:00:00+01:00")
        self.assertTrue(im_suchgebiet(aus_db("f", "F", "x", {"laender": ["ESP"], "comunidades": ["ES43"]}), rel))
        self.assertFalse(im_suchgebiet(aus_db("f", "F", "x", {"laender": ["ESP"], "comunidades": ["ES30"]}), rel))


if __name__ == "__main__":
    unittest.main()
