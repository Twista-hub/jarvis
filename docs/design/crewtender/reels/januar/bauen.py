"""Test reel for Instagram and Facebook, January 2027 (Benjamin 28.12.2026: one last test in a faster style, because the
December reels were watched for about one second). 1080x1920, 13.5 s, no sound (music is chosen in the app when posting).
Different from the December reels: the hook (a big number) is in the very first frame, no logo intro, one hard cut
about every two seconds, a countdown from 5 to 1. The five tenders are real open notices with one lot each, so the
estimated value belongs to the tender (candidates: `social.py top`, run 28.12.2026). Writes HTML; frames with
../render.cjs, video with ffmpeg (see machen.sh)."""
import pathlib, re
hier = pathlib.Path(__file__).parent
quelle = (hier.parent.parent / "posts" / "entwuerfe.py").read_text(encoding="utf-8")
LOGO = re.search(r"LOGO = '''(.*?)'''", quelle, re.S).group(1)
FOTOS = (hier.parent.parent / "posts" / "fotos").resolve()

# Rank, trade, what, place, value, deadline, photo, veil colours (top, bottom)
AUFTRAEGE = [
    (5, "Trockenbau", "Staatliche Kunsthalle", "Karlsruhe", "1,5", "22.02.2027", "haeuser", "13,120,130", "8,70,80"),
    (4, "Gebäudereinigung", "WC-Anlagen an Autobahn-Rastanlagen", "Hohe Börde, Sachsen-Anhalt", "3,1", "05.02.2027", "fenster", "31,111,168", "15,58,90"),
    (3, "Sicherheitsdienst", "Gemeinschaftsunterkünfte", "Neustadt a. d. Waldnaab", "3,6", "11.01.2027", "team", "58,72,150", "26,32,84"),
    (2, "Elektro", "Gesamtschule Nord+", "Kassel", "4,6", "03.02.2027", "haeuser", "24,96,150", "10,44,76"),
    (1, "Verpflegung", "Aufnahmeeinrichtung des Landes", "Bitburg", "13,4", "14.01.2027", "checkliste", "190,104,18", "110,52,6"),
]
HAKEN, DAUER_KARTE, ENDE = 1.5, 1.9, 2.5  # seconds: hook, each tender, closing card
DAUER = HAKEN + DAUER_KARTE * len(AUFTRAEGE) + ENDE

KOPF = """<!doctype html><html><head><meta charset="utf-8"><style>
*{box-sizing:border-box;margin:0;padding:0} body{width:1080px;height:1920px;overflow:hidden;font-family:"Inter",system-ui,sans-serif;-webkit-font-smoothing:antialiased;background:#0f3a5a}
.szene{position:absolute;inset:0;overflow:hidden;color:#fff;visibility:hidden}
.foto{position:absolute;inset:-60px;background-size:cover;background-position:center;animation:zoom 2.2s linear both}
.schleier{position:absolute;inset:0}
.rang{position:absolute;left:64px;top:250px;font-size:230px;font-weight:900;line-height:1;letter-spacing:-.05em;animation:rein .22s cubic-bezier(.2,.9,.3,1.2) both}
.rang small{font-size:110px;opacity:.75;vertical-align:.5em;margin-right:6px}
.gewerk{position:absolute;left:72px;right:60px;top:520px;font-size:76px;font-weight:850;line-height:1.05;letter-spacing:-.02em;animation:hoch .25s ease-out both}
.was{position:absolute;left:72px;right:60px;top:700px;font-size:44px;font-weight:600;line-height:1.2;color:#eaf6fd;animation:hoch .25s ease-out both}
.wert{position:absolute;left:60px;right:60px;top:890px;padding:44px 48px 40px;border-radius:44px;background:#fff;color:#14202b;box-shadow:0 50px 90px -30px rgba(0,0,0,.6);animation:karte .3s cubic-bezier(.2,.9,.25,1.15) both}
.wert .k{font-size:30px;font-weight:700;color:#66665f;letter-spacing:.06em;text-transform:uppercase}
.wert .z{font-size:190px;font-weight:900;letter-spacing:-.05em;line-height:1.05;white-space:nowrap}
.wert .z span{font-size:84px;letter-spacing:-.02em;margin-left:14px}
.wert .u{display:flex;justify-content:space-between;gap:20px;margin-top:22px;padding-top:26px;border-top:2px solid #e3eef6;font-size:38px;font-weight:800}
.wert .u i{font-style:normal;font-size:26px;font-weight:600;color:#66665f;display:block;margin-bottom:4px}
.quelle{position:absolute;left:72px;right:72px;top:1500px;font-size:26px;color:#eaf6fd;opacity:.85}
.punkte{position:absolute;left:72px;top:170px;display:flex;gap:12px} .punkte b{width:150px;height:10px;border-radius:5px;background:rgba(255,255,255,.3)} .punkte b.an{background:#fff}
.haken .k{position:absolute;left:72px;top:270px;font-size:38px;font-weight:800;letter-spacing:.1em;color:#ffd98a}
.haken .z{position:absolute;left:60px;top:360px;font-size:330px;font-weight:900;letter-spacing:-.055em;line-height:.95;animation:puls 1.5s ease-out both;transform-origin:left center}
.haken .e{position:absolute;left:72px;top:700px;font-size:150px;font-weight:900;letter-spacing:-.03em}
.haken .t{position:absolute;left:72px;right:60px;top:930px;font-size:78px;font-weight:850;line-height:1.08;letter-spacing:-.02em}
.haken .t span{color:#ffd98a}
.haken .p{position:absolute;left:72px;top:1330px;font-size:54px;font-weight:800;padding:22px 40px;border-radius:999px;background:#fff;color:#15507e}
.ende{display:grid;place-content:center;justify-items:center;text-align:center;gap:30px;background:linear-gradient(165deg,#eef8fe 0%,#d6ecfa 55%,#c2e2f6 100%);color:#102a40;padding-bottom:180px}
.ende svg{width:200px;height:200px;border-radius:52px;box-shadow:0 30px 60px -24px rgba(21,50,75,.6);animation:rein .3s ease-out both}
.ende h2{font-size:84px;font-weight:900;letter-spacing:-.025em;line-height:1.05;max-width:940px;animation:hoch .3s ease-out both}
.ende p{font-size:40px;color:#2a4a63;max-width:880px;line-height:1.25}
.ende .knopf{margin-top:8px;padding:28px 60px;border-radius:24px;font-size:48px;font-weight:800;color:#fff;background:linear-gradient(180deg,#4fb3ea,#2a8fd0 48%,#1f6fa8);box-shadow:0 18px 36px -16px rgba(31,95,139,.9),inset 0 1px 0 rgba(255,255,255,.55)}
.ende .klein{font-size:28px;opacity:.75}
@keyframes zoom{from{transform:scale(1.0)}to{transform:scale(1.1)}}
@keyframes rein{from{opacity:0;transform:scale(1.5)}to{opacity:1;transform:none}}
@keyframes hoch{from{opacity:0;transform:translateY(60px)}to{opacity:1;transform:none}}
@keyframes karte{from{opacity:0;transform:translateY(200px) scale(.94)}to{opacity:1;transform:none}}
@keyframes puls{0%{transform:scale(1.12)}100%{transform:scale(1)}}
</style></head><body>"""
FUSS = """<script>
window.setT=t=>{document.querySelectorAll(".szene").forEach(s=>{s.style.visibility=t>=+s.dataset.von&&t<+s.dataset.bis?"visible":"hidden"});
document.getAnimations().forEach(a=>{a.pause();a.currentTime=t*1000});};
</script></body></html>"""


def szene(von: float, bis: float, klasse: str, inhalt: str) -> str:
    """One scene, visible from `von` to `bis`; every animation inside starts at `von`."""
    inhalt = re.sub(r'data-d="([\d.]+)"', lambda m: f'style="animation-delay:{von + float(m.group(1)):.2f}s"', inhalt)
    return f'<div class="szene {klasse}" data-von="{von:.2f}" data-bis="{bis:.2f}">{inhalt}</div>'


def hintergrund(foto: str, oben: str, unten: str) -> str:
    return (f'<div class="foto" data-d="0" ></div>'.replace('></div>', f' data-foto="{foto}"></div>') +
            f'<div class="schleier" style="background:linear-gradient(170deg,rgba({oben},.80) 0%,rgba({oben},.62) 30%,rgba({unten},.90) 62%,rgba({unten},.98) 100%)"></div>')


teile = [szene(0, HAKEN, "haken", hintergrund("haeuser", "21,80,126", "10,40,66") + '''
<div class="k">ÖFFENTLICHE AUFTRÄGE · JETZT OFFEN</div><div class="z" data-d="0">26</div><div class="e">Mio. €</div>
<div class="t">in nur <span>5 Aufträgen.</span><br>Welcher passt zu dir?</div><div class="p">Top 5 ↓</div>''')]
for i, (rang, gewerk, was, ort, wert, frist, foto, oben, unten) in enumerate(AUFTRAEGE):
    von = HAKEN + DAUER_KARTE * i
    punkte = "".join(f'<b class="{"an" if j <= i else ""}"></b>' for j in range(len(AUFTRAEGE)))
    teile.append(szene(von, von + DAUER_KARTE, "", hintergrund(foto, oben, unten) + f'''
<div class="punkte">{punkte}</div><div class="rang" data-d="0"><small>#</small>{rang}</div>
<div class="gewerk" data-d="0.08">{gewerk}</div><div class="was" data-d="0.14">{was}</div>
<div class="wert" data-d="0.2"><div class="k">Geschätzter Auftragswert</div><div class="z">{wert}<span>Mio. €</span></div>
<div class="u"><div><i>Ort</i>{ort}</div><div style="text-align:right"><i>Angebotsfrist</i>{frist}</div></div></div>
<div class="quelle">Echte Ausschreibung · Quelle: oeffentlichevergabe.de</div>'''))
von = HAKEN + DAUER_KARTE * len(AUFTRAEGE)
teile.append(szene(von, DAUER + 1, "ende", f'''<div data-d="0" style="animation:rein .3s ease-out both">{LOGO}</div>
<h2 data-d="0.1">Welcher Auftrag passt zu deiner Firma?</h2><p>Crewtender liest jeden Morgen alle neuen Ausschreibungen und zeigt dir die passenden.</p>
<div class="knopf">crewtender.eu</div><div class="klein">Kostenlos testen, ohne Kreditkarte</div>'''))
html = KOPF + "".join(teile) + FUSS
html = re.sub(r'style="animation-delay:([\d.]+)s"\s+data-foto="(\w+)"', lambda m: f'style="animation-delay:{m.group(1)}s;background-image:url(\'file://{FOTOS}/{m.group(2)}.jpg\')"', html)
(hier / "reel6-top5.html").write_text(html, encoding="utf-8")
print(DAUER)
