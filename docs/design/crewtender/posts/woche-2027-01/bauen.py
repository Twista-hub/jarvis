"""Facebook/Instagram package, weeks 1-2/2027 (posts Mon 04.01. to Fri 15.01., Mon/Wed/Fri). Data from
`social.py woche` (run 27.12.2026): new public tenders 20-26 Dec 2026 per trade, best current tender. The tips use
the texts of alarm/social.py (TIPPS), the plan page (web/src/plaene.ts) and the country sources, with example data. Backgrounds: photos from ../fotos (see ../motive.py). Writes HTML; render with: node rendern.cjs."""
import pathlib, re, sys
hier = pathlib.Path(__file__).parent
sys.path.insert(0, str(hier.parent))
from motive import foto  # noqa: E402
quelle = (hier.parent / "entwuerfe.py").read_text(encoding="utf-8")
LOGO = re.search(r"LOGO = '''(.*?)'''", quelle, re.S).group(1)
BASE = re.search(r"BASE = '''(.*?)'''", quelle, re.S).group(1)
HELL = "background:radial-gradient(800px 600px at 100% 0%,rgba(124,198,240,.6),transparent 60%),radial-gradient(700px 600px at 0% 100%,rgba(22,138,173,.3),transparent 65%),linear-gradient(160deg,#eef8fe 0%,#d6ecfa 55%,#c2e2f6 100%);color:#102a40"
DUNKEL = "background:radial-gradient(900px 700px at 90% 0%,rgba(160,220,250,.55),transparent 60%),radial-gradient(800px 700px at 0% 100%,rgba(22,138,173,.45),transparent 60%),linear-gradient(165deg,#2a86c4 0%,#1f6fa8 45%,#15507e 100%);color:#fff"
marke = f'<div class="marke" style="left:72px;top:64px">{LOGO}Crewtender</div>'
ROT, GELB, BLAU, GRUEN, GRAU = "#c0392b", "#d68910", "#1f6fa8", "#1e8449", "#8a8a84"


def tipp(kopf: str, zeile1: str, zeile2: str, text: str, zeilen: list[tuple[str, str, str, str]], fuss: str, bild: str, dunkel: bool = False) -> str:
    """Tip layout: headline in two lines, one sentence, four white rows (title, note, label on the right, colour)."""
    akzent, hinweis, satz, rand = ("#d4efff", "#eaf6fd", "#eaf6fd", "#eaf6fd") if dunkel else ("#1f6fa8", "#24506e", "#2a4a63", "#24506e")
    karten = "".join(f'''<div style="display:flex;align-items:center;gap:22px;padding:24px 30px;border-radius:24px;background:#fff;border:1px solid #e3eef6;margin-bottom:16px;box-shadow:0 20px 40px -28px rgba(21,50,75,.5)">
<span style="flex:0 0 14px;height:64px;border-radius:7px;background:{farbe}"></span><div style="flex:1"><div style="font-size:30px;font-weight:800;color:#14202b">{t}</div><div style="font-size:21px;color:#66665f;margin-top:4px">{n}</div></div>
<span style="font-size:24px;font-weight:800;color:{farbe};text-align:right;white-space:nowrap">{rechts}</span></div>''' for t, n, rechts, farbe in zeilen)
    return BASE + f'''<div class="post" style="{DUNKEL if dunkel else HELL}">{foto(bild, dunkel)}{marke}
<div style="position:absolute;left:72px;right:72px;top:170px"><div style="font-size:24px;font-weight:700;color:{akzent};letter-spacing:.12em;text-transform:uppercase;margin-bottom:18px">{kopf}</div>
<div style="font-size:74px;font-weight:850;line-height:1.03;letter-spacing:-.025em;{"text-shadow:0 4px 24px rgba(10,40,65,.45)" if dunkel else ""}">{zeile1}<br><span style="color:{akzent}">{zeile2}</span></div>
<div style="font-size:30px;line-height:1.35;margin-top:26px;color:{satz};max-width:610px">{text}</div></div>
<div style="position:absolute;left:72px;right:72px;top:640px">{karten}</div>
<div class="fuss" style="color:{rand}"><span style="font-weight:700">crewtender.eu</span><span class="klein">{fuss}</span></div></div></body></html>'''


# 1 — Mon 04.01.: number of the week (real data, oeffentlichevergabe.de, 20–26 Dec 2026)
gewerke = [("Joinery", 90), ("Electrical work", 77), ("Plumbing & heating", 71), ("Building cleaning", 67), ("Painting & drywall", 63), ("Roofing & carpentry", 45), ("Flooring & tiling", 42), ("Security services", 23), ("Landscaping & winter service", 16)]
hoechst = max(n for _, n in gewerke)
balken = "".join(f'''<div style="display:grid;grid-template-columns:330px 1fr 60px;align-items:center;gap:16px;margin-bottom:14px"><span style="font-size:24px;font-weight:600">{g}</span>
<span style="height:30px;border-radius:9px;background:linear-gradient(90deg,#bfe7ff,#ffffff);width:{round(100 * n / hoechst)}%"></span><span style="font-size:26px;font-weight:800;text-align:right">{n}</span></div>''' for g, n in gewerke)
p1 = BASE + f'''<div class="post" style="{DUNKEL}">{foto("haeuser", True)}{marke}
<div style="position:absolute;left:72px;right:72px;top:170px"><div style="font-size:24px;font-weight:700;color:#d4efff;letter-spacing:.12em;text-transform:uppercase;margin-bottom:10px">Number of the week · 20–26 Dec 2026</div>
<div style="font-size:190px;font-weight:850;letter-spacing:-.045em;line-height:1">2,024</div>
<div style="font-size:40px;font-weight:800;line-height:1.15;margin-top:34px">new public tenders in Germany – in Christmas week</div></div>
<div style="position:absolute;left:72px;right:72px;top:640px;padding:34px 36px 22px;border-radius:30px;background:rgba(255,255,255,.12);border:1.5px solid rgba(255,255,255,.35)">
<div style="font-size:22px;color:#d4efff;margin-bottom:20px">Selected trades (a tender can count for several)</div>{balken}</div>
<div class="fuss" style="color:#eaf6fd"><span style="font-weight:700">crewtender.eu</span><span class="klein">Source: oeffentlichevergabe.de</span></div></div></body></html>'''

# 2 — Wed 06.01.: tender of the week (real notice)
p2 = BASE + f'''<div class="post" style="{HELL}">{foto("fenster")}{marke}
<div style="position:absolute;left:72px;right:72px;top:170px"><div style="font-size:24px;font-weight:700;color:#1f6fa8;letter-spacing:.12em;text-transform:uppercase;margin-bottom:18px">Tender of the week</div>
<div style="font-size:66px;font-weight:850;line-height:1.05;letter-spacing:-.02em">Cleaning contract<br><span style="color:#1f6fa8">open for bids.</span></div></div>
<div style="position:absolute;left:72px;right:72px;top:480px;padding:48px 50px 44px;border-radius:40px;background:rgba(255,255,255,.82);border:1.5px solid rgba(255,255,255,.95);box-shadow:0 50px 90px -40px rgba(21,50,75,.55)">
<div style="display:inline-block;padding:10px 20px;border-radius:999px;background:#e8f2f9;color:#1f5f8b;font-weight:800;font-size:22px;margin-bottom:26px">Real public tender · Germany</div>
<div style="font-size:42px;font-weight:800;line-height:1.2;color:#14202b">Building cleaning for the municipal buildings of Hennigsdorf</div>
<div style="font-size:24px;color:#66665f;margin:14px 0 34px;font-style:italic">„Neuvergabe von Gebäudereinigungsleistungen in kommunalen Einrichtungen“</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:18px">
<div style="padding:22px;border-radius:22px;background:#fff;border:1px solid #e3eef6"><div style="font-size:20px;color:#66665f">Place</div><div style="font-size:32px;font-weight:800;color:#14202b">Hennigsdorf</div></div>
<div style="padding:22px;border-radius:22px;background:#fff;border:1px solid #e3eef6"><div style="font-size:20px;color:#66665f">Bid deadline</div><div style="font-size:32px;font-weight:800;color:#14202b">22 Jan 2027</div></div></div></div>
<div style="position:absolute;left:72px;right:72px;top:1120px;font-size:34px;font-weight:700;line-height:1.25;color:#24506e">Crewtender finds tenders like this every morning – and tells you which ones fit.</div>
<div class="fuss" style="color:#24506e"><span style="font-weight:700">crewtender.eu</span><span class="klein">Source: oeffentlichevergabe.de</span></div></div></body></html>'''

# 3 — Fri 08.01.: countries and sources (real sources)
p3 = tipp("Crewtender tip", "Not only Germany.", "Tenders abroad, too.", "Crewtender reads public tenders from official sources across Europe and from the US federal government.", [
    ("Germany", "oeffentlichevergabe.de", "every day", BLAU), ("Whole EU", "TED, Publications Office of the EU", "every day", BLAU),
    ("Spain, Italy, Poland", "National open-data portals", "every day", GRUEN), ("USA", "SAM.gov, federal agencies", "every day", GRUEN)], "Sources as named · crewtender.eu", "lupe")

# 4 — Mon 11.01.: deadlines (example data)
p4 = tipp("Crewtender tip", "New year,", "full calendar.", "All deadlines of your tenders in one list – Crewtender reminds you 7 and 2 days before each bid is due.", [
    ("Building cleaning, 6 schools", "Reminder 7 days before", "Bid due 18 Jan", ROT), ("Security, town hall", "Bidder questions deadline", "Questions until 15 Jan", GELB),
    ("Winter service, 20 sites", "Reminders 7 and 2 days before", "Bid due 26 Jan", BLAU), ("Catering, care home", "Reminders 7 and 2 days before", "Bid due 2 Feb", BLAU)], "Example tenders for illustration", "wecker")

# 5 — Wed 13.01.: crew app (example data)
p5 = tipp("Crewtender tip", "Your crew's app.", "In 6 languages.", "Your staff see their shifts on their phone and record their times – in German, English, Polish, Spanish, Italian or French.", [
    ("Mon · Office cleaning", "06:00–09:00 · Building A", "Confirmed", GRUEN), ("Tue · Event security", "18:00–02:00 · Hall 3", "Confirmed", GRUEN),
    ("Wed · Winter service", "04:00–08:00 · 12 sites", "Open", GELB), ("Times this week", "Recorded on the phone", "14.5 h", BLAU)], "Example data for illustration", "team")

# 6 — Fri 15.01.: free plan (plan page)
p6 = tipp("Crewtender tip", "Start for free.", "0 € – for good.", "The free plan shows you public tenders that fit your company. No card needed.", [
    ("Tenders that fit you", "1 search profile, 1 country", "Free", GRUEN), ("Short overview", "For every tender", "Free", GRUEN),
    ("Weekly summary", "By e-mail", "Free", GRUEN), ("More when you need it", "Daily alert, fact sheets, crew planning", "Paid plans", BLAU)], "See crewtender.eu for all plans", "checkliste")

for n, h in [("1-mo-zahl-der-woche", p1), ("2-mi-ausschreibung-der-woche", p2), ("3-fr-laender", p3), ("4-mo-fristen", p4), ("5-mi-team-app", p5), ("6-fr-kostenlos", p6)]:
    (hier / f"{n}.html").write_text(h, encoding="utf-8")
