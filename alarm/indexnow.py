"""IndexNow: tells Bing (and through it ChatGPT search and Copilot), Yandex, Seznam and Naver about new and changed
pages of crewtender.eu right away, instead of waiting for their crawlers (08.12.2026: Bingbot fetched 92 pages in a
month). Reads our own sitemaps, no database, no AI, no secret: the key is public by design (/<key>.txt).

  python3 alarm/indexnow.py           pages with lastmod today or yesterday, on Mondays also all trade pages
  python3 alarm/indexnow.py alle      every address of the sitemaps (once, after the start)
  python3 alarm/indexnow.py probe     only print what would be sent
"""
import datetime as dt
import json
import re
import sys
import urllib.error
import urllib.request

ADRESSE = "https://crewtender.eu"
SCHLUESSEL = "deff6fba366a662c21866baa8ed5e41d"  # same as INDEXNOW_SCHLUESSEL in web/src/gewerke.ts
SITEMAPS = ["/sitemap-seiten.xml", "/sitemap-ausschreibungen.xml", "/sitemap-auftraggeber.xml"]
UA = "Crewtender-IndexNow/1.0 (+https://crewtender.eu)"
JE_ANFRAGE = 10_000  # limit of the IndexNow protocol


def lesen(pfad: str) -> list[tuple[str, str]]:
    """(address, lastmod or "") of a sitemap."""
    req = urllib.request.Request(ADRESSE + pfad, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=60) as r:
        xml = r.read().decode("utf-8")
    return [(m.group(1), m.group(2) or "") for m in re.finditer(r"<loc>([^<]+)</loc>(?:<lastmod>([^<]+)</lastmod>)?", xml)]


def auswahl(eintraege: list[tuple[str, str]], alle: bool, heute: dt.date) -> list[str]:
    if alle:
        return [u for u, _ in eintraege]
    grenze = (heute - dt.timedelta(days=1)).isoformat()
    neu = [u for u, d in eintraege if d and d >= grenze]
    # Trade pages have no lastmod but new examples every day: once a week is enough.
    if heute.weekday() == 0:
        neu += [u for u, d in eintraege if not d and "/ausschreibungen" in u]
    return list(dict.fromkeys(neu))


def senden(urls: list[str]) -> None:
    for i in range(0, len(urls), JE_ANFRAGE):
        teil = urls[i:i + JE_ANFRAGE]
        daten = json.dumps({"host": "crewtender.eu", "key": SCHLUESSEL, "keyLocation": f"{ADRESSE}/{SCHLUESSEL}.txt", "urlList": teil}).encode()
        req = urllib.request.Request("https://api.indexnow.org/indexnow", data=daten, method="POST",
                                     headers={"Content-Type": "application/json; charset=utf-8", "User-Agent": UA})
        try:
            with urllib.request.urlopen(req, timeout=60) as r:
                print(f"IndexNow: {len(teil)} Adressen, Antwort {r.status}")
        except urllib.error.HTTPError as e:
            # 200/202 = accepted; 403 = key not valid; 422 = addresses not of this host; 429 = too many requests.
            print(f"IndexNow: {len(teil)} Adressen, Fehler {e.code} {e.read()[:300]!r}")
            raise SystemExit(1)


def main() -> None:
    modus = sys.argv[1] if len(sys.argv) > 1 else ""
    eintraege: list[tuple[str, str]] = []
    for s in SITEMAPS:
        e = lesen(s)
        print(f"{s}: {len(e)} Adressen")
        eintraege += e
    urls = auswahl(eintraege, modus == "alle", dt.date.today())
    print(f"Zu melden: {len(urls)}")
    for u in urls[:10]:
        print("  ", u)
    if urls and modus != "probe":
        senden(urls)


if __name__ == "__main__":
    main()
