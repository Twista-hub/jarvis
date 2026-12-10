"""Reels for Instagram and Facebook, December 2026 (Benjamin 10.12.2026: no Make/Buffer automation, "neue Videos
hochladen bei Insta und Facebook"). Three vertical videos, 1080x1920, 15 s, no sound (music is chosen in the app when
posting). German like reel2, because the readers are German firms. Photos from ../../posts/fotos (Canva image
generation, no real persons). Numbers: social.py woche from 09.12.2026; the tender is a real notice; reminders are
example data and say so. Writes HTML; frames with ../render.cjs, video with ffmpeg (see machen.sh)."""
import pathlib, re
hier = pathlib.Path(__file__).parent
quelle = (hier.parent.parent / "posts" / "entwuerfe.py").read_text(encoding="utf-8")
LOGO = re.search(r"LOGO = '''(.*?)'''", quelle, re.S).group(1)
FOTOS = (hier.parent.parent / "posts" / "fotos").resolve()

KOPF = """<!doctype html><html><head><meta charset="utf-8"><style>
*{box-sizing:border-box;margin:0;padding:0} body{width:1080px;height:1920px;overflow:hidden;font-family:"Inter",system-ui,sans-serif;-webkit-font-smoothing:antialiased}
.post{position:relative;width:1080px;height:1920px;overflow:hidden;color:#fff;background:#15507e}
.foto{position:absolute;inset:-40px;background-size:cover;background-position:center;animation:zoom 15s linear both}
@keyframes zoom{from{transform:scale(1.0)}to{transform:scale(1.12)}}
.schleier{position:absolute;inset:0;background:linear-gradient(170deg,rgba(31,111,168,.78) 0%,rgba(31,111,168,.55) 32%,rgba(21,80,126,.86) 62%,rgba(15,58,90,.97) 100%)}
.marke{position:absolute;left:72px;top:110px;display:flex;align-items:center;gap:16px;font-weight:800;font-size:38px;animation:ein .6s ease-out both}
.marke svg{width:70px;height:70px;border-radius:18px;box-shadow:0 10px 24px -10px rgba(0,0,0,.5)}
.kicker{position:absolute;left:72px;top:290px;font-size:30px;font-weight:700;letter-spacing:.12em;color:#d4efff;animation:hoch .6s ease-out .3s both}
.h{position:absolute;left:72px;right:60px;top:350px;font-size:92px;font-weight:850;line-height:1.03;letter-spacing:-.025em;text-shadow:0 6px 30px rgba(10,40,65,.4)}
.h span{display:block;animation:hoch .7s ease-out both} .h .b{color:#d4efff}
.karte{position:absolute;left:60px;right:60px;padding:30px 36px;border-radius:30px;background:#fff;color:#14202b;box-shadow:0 40px 80px -30px rgba(5,20,35,.6);animation:karte .6s cubic-bezier(.2,.9,.25,1.1) both}
.zeile{display:flex;align-items:center;gap:20px} .strich{flex:0 0 14px;height:70px;border-radius:7px}
.t{flex:1;min-width:0} .t b{display:block;font-size:34px;font-weight:800} .t small{display:block;font-size:24px;color:#66665f;margin-top:4px}
.r{flex:0 0 auto;font-size:30px;font-weight:800;text-align:right}
.hinweis{position:absolute;left:72px;right:72px;bottom:330px;font-size:24px;color:#eaf6fd;opacity:.8;animation:ein .6s ease-out both}
.ende{position:absolute;inset:0;z-index:10;display:grid;place-content:center;justify-items:center;text-align:center;gap:28px;background:linear-gradient(165deg,#eef8fe 0%,#d6ecfa 55%,#c2e2f6 100%);color:#102a40;animation:ende .7s ease-out both}
.ende svg{width:200px;height:200px;border-radius:52px;box-shadow:0 30px 60px -24px rgba(21,50,75,.6)}
.ende h2{font-size:70px;font-weight:850;letter-spacing:-.02em;line-height:1.06;max-width:920px}
.ende p{font-size:36px;color:#2a4a63;max-width:880px}
.ende .knopf{margin-top:8px;padding:26px 56px;border-radius:22px;font-size:42px;font-weight:800;color:#fff;background:linear-gradient(180deg,#4fb3ea,#2a8fd0 48%,#1f6fa8);box-shadow:0 18px 36px -16px rgba(31,95,139,.9),inset 0 1px 0 rgba(255,255,255,.55)}
.ende .klein{font-size:24px;opacity:.7}
@keyframes ein{from{opacity:0}to{opacity:1}}
@keyframes hoch{from{opacity:0;transform:translateY(50px)}to{opacity:1;transform:none}}
@keyframes karte{from{opacity:0;transform:translateY(160px) scale(.96)}to{opacity:1;transform:none}}
@keyframes ende{from{opacity:0;transform:scale(1.04)}to{opacity:1;transform:none}}
@keyframes wachsen{from{width:0}}
</style></head><body><div class="post">"""
FUSS = """<script>
window.setT=t=>{document.getAnimations().forEach(a=>{a.pause();a.currentTime=t*1000});
document.querySelectorAll("[data-ziel]").forEach(el=>{const s=+el.dataset.start,z=+el.dataset.ziel,d=+(el.dataset.dauer||1.4),p=Math.min(1,Math.max(0,(t-s)/d));el.textContent=Math.round(z*(1-Math.pow(1-p,3))).toLocaleString("de-DE");});};
</script></body></html>"""


def grund(foto: str, kicker: str, zeile1: str, zeile2: str) -> str:
    return (f'<div class="foto" style="background-image:url(\'file://{FOTOS}/{foto}.jpg\')"></div><div class="schleier"></div>'
            f'<div class="marke">{LOGO}Crewtender</div><div class="kicker">{kicker}</div>'
            f'<div class="h"><span style="animation-delay:.5s">{zeile1}</span><span class="b" style="animation-delay:1.1s">{zeile2}</span></div>')


def ende(start: float, titel: str, text: str, klein: str) -> str:
    return f'<div class="ende" style="animation-delay:{start}s">{LOGO}<h2>{titel}</h2><p>{text}</p><div class="knopf">crewtender.eu</div><div class="klein">{klein}</div></div>'


def karte(top: int, start: float, farbe: str, titel: str, notiz: str, rechts: str) -> str:
    return (f'<div class="karte" style="top:{top}px;animation-delay:{start}s"><div class="zeile"><span class="strich" style="background:{farbe}"></span>'
            f'<span class="t"><b>{titel}</b><small>{notiz}</small></span><span class="r" style="color:{farbe}">{rechts}</span></div></div>')


ROT, GELB, BLAU, GRUEN = "#c0392b", "#d68910", "#1f6fa8", "#1e8449"

# Reel 3: number of the week (real data, 02.–08.12.2026)
gewerke = [("Elektro", 82), ("Sanitär & Heizung", 82), ("Tischler", 77), ("Dach & Zimmerei", 69), ("Gebäudereinigung", 63), ("Maler & Trockenbau", 59)]
balken = "".join(f'''<div style="display:grid;grid-template-columns:330px 1fr 70px;align-items:center;gap:16px;margin-bottom:18px;animation:ein .4s ease-out {6.0 + .35 * i:.2f}s both">
<span style="font-size:30px;font-weight:700">{g}</span><span style="height:34px;border-radius:10px;background:linear-gradient(90deg,#bfe7ff,#fff);width:{round(100 * n / 82)}%;animation:wachsen .9s ease-out {6.0 + .35 * i:.2f}s both"></span>
<span style="font-size:32px;font-weight:850;text-align:right">{n}</span></div>''' for i, (g, n) in enumerate(gewerke))
reel3 = KOPF + grund("haeuser", "ZAHL DER WOCHE · 2.–8. DEZEMBER", "So viele neue", "öffentliche Aufträge:") + f'''
<div style="position:absolute;left:60px;top:640px;font-size:300px;font-weight:850;letter-spacing:-.05em;line-height:1;animation:ein .3s ease-out 1.9s both;font-variant-numeric:tabular-nums" data-ziel="1937" data-start="2.0" data-dauer="2.2">0</div>
<div style="position:absolute;left:72px;top:960px;font-size:46px;font-weight:800;animation:hoch .6s ease-out 3.6s both">in nur einer Woche, in ganz Deutschland.</div>
<div style="position:absolute;left:60px;right:60px;top:1090px;padding:36px 40px 20px;border-radius:30px;background:rgba(255,255,255,.12);border:1.5px solid rgba(255,255,255,.35);animation:ein .5s ease-out 5.6s both">{balken}</div>
<div class="hinweis" style="animation-delay:6.2s">Quelle: oeffentlichevergabe.de · ein Auftrag kann zu mehreren Gewerken zählen</div>
''' + ende(11.2, "Welche davon passen zu deiner Firma?", "Crewtender liest jeden Morgen alle neuen Ausschreibungen und zeigt dir die passenden.", "Kostenlos testen, ohne Kreditkarte") + "</div>" + FUSS

# Reel 4: tender of the week (real notice)
reel4 = KOPF + grund("fenster", "AUSSCHREIBUNG DER WOCHE", "Reinigungsfirma?", "Dieser Auftrag ist offen.") + f'''
<div class="karte" style="top:700px;padding:44px 44px 40px;animation-delay:2.0s">
<div style="display:inline-block;padding:10px 20px;border-radius:999px;background:#e8f2f9;color:#1f5f8b;font-weight:800;font-size:24px;margin-bottom:24px">Echte öffentliche Ausschreibung</div>
<div style="font-size:50px;font-weight:850;line-height:1.15">Unterhaltsreinigung ab Mai 2027</div>
<div style="font-size:30px;color:#66665f;margin-top:14px">Grün Berlin GmbH</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:18px;margin-top:34px">
<div style="padding:24px;border-radius:22px;background:#f4f8fb;animation:ein .4s ease-out 3.2s both"><div style="font-size:24px;color:#66665f">Ort</div><div style="font-size:40px;font-weight:850">Berlin</div></div>
<div style="padding:24px;border-radius:22px;background:#fff3ec;animation:ein .4s ease-out 3.6s both"><div style="font-size:24px;color:#9a4a1a">Angebotsfrist</div><div style="font-size:40px;font-weight:850;color:#b04a17">14.01.2027</div></div></div></div>
<div style="position:absolute;left:72px;right:72px;top:1290px;font-size:46px;font-weight:800;line-height:1.2;animation:hoch .6s ease-out 5.4s both">Solche Aufträge findet Crewtender jeden Morgen – passend zu deinem Gewerk und deiner Region.</div>
<div class="hinweis" style="animation-delay:5.8s">Quelle: oeffentlichevergabe.de</div>
''' + ende(10.6, "Finde deinen nächsten Auftrag.", "Echte Ausschreibungen durchsuchen – kostenlos, ohne Anmeldung.", "crewtender.eu → Demo") + "</div>" + FUSS

# Reel 5: deadlines over the holidays (example data)
reel5 = KOPF + grund("wecker", "TIPP FÜR DIE FEIERTAGE", "Weihnachten?", "Die Fristen laufen weiter.") + \
    karte(720, 2.0, ROT, "Gebäudereinigung, 4 Schulen", "Erinnerung 7 Tage vorher", "Frist 7. Jan") + \
    karte(890, 2.6, GELB, "Sicherheitsdienst, Bezirksamt", "Erinnerung 7 Tage vorher", "Frist 11. Jan") + \
    karte(1060, 3.2, BLAU, "Winterdienst, 12 Standorte", "Erinnerungen 7 und 2 Tage vorher", "Frist 14. Jan") + \
    karte(1230, 3.8, BLAU, "Catering, Kitas", "Frist für Bieterfragen", "Fragen bis 5. Jan") + '''
<div style="position:absolute;left:72px;right:72px;top:1450px;font-size:44px;font-weight:800;line-height:1.2;animation:hoch .6s ease-out 5.4s both">Crewtender erinnert dich 7 und 2 Tage vor jeder Frist – per Mail und aufs Handy.</div>
<div class="hinweis" style="animation-delay:5.8s">Beispieldaten zur Veranschaulichung</div>
''' + ende(10.6, "Keine Frist mehr verpassen.", "Auch nicht zwischen den Jahren.", "Kostenlos testen auf crewtender.eu") + "</div>" + FUSS

for n, h in (("reel3-zahl-der-woche", reel3), ("reel4-ausschreibung-berlin", reel4), ("reel5-fristen-feiertage", reel5)):
    (hier / f"{n}.html").write_text(h, encoding="utf-8")
