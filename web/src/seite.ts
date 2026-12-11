import { grundTags, seitenTitel } from "./seo.ts";
import { STIL_PFAD } from "./stil.ts";
import { kachelSymbole, symbol } from "./symbole.ts";
import { marked } from "marked";

// Page frame: plain HTML (the only script is /app.js, see app.ts), readable on a phone, light and dark.

export const ZEICHEN = `<svg viewBox="-540 -540 1080 1080" aria-hidden="true"><rect x="-540" y="-540" width="1080" height="1080" rx="250" fill="#15324b"/><circle r="300" fill="none" stroke="#fff" stroke-width="88" stroke-linecap="round" stroke-dasharray="1450 1885" transform="rotate(40)"/><circle r="300" fill="none" stroke="#ff6b35" stroke-width="88" stroke-linecap="round" stroke-dasharray="1 1884" transform="rotate(40)"/><path d="M-115 5 L-30 90 L130 -85" fill="none" stroke="#ff6b35" stroke-width="80" stroke-linecap="round" stroke-linejoin="round"/><circle cx="-130" cy="-120" r="34" fill="#168aad"/><circle cx="-30" cy="-160" r="34" fill="#168aad"/></svg>`;

/**
 * Buttons that set the page language and go on (register, demo), as one form sent with POST. They were links to
 * /sprache?zu=…&weiter=… until 04.12.2026; on 27.11.2026 a scraper disguised as ordinary browsers called such addresses
 * 20,000 times in a day from 41,000 addresses. Now no page links to /sprache any more and GET is refused there.
 */
export function sprachKnoepfe(zu: string, knoepfe: [pfad: string, text: string, zweit?: boolean][]): string {
  return `<form method="post" action="/sprache" class="knopf-zeile sprach-knoepfe"><input type="hidden" name="zu" value="${escape(zu)}">${knoepfe.map(([pfad, text, zweit]) => `<button class="knopf${zweit ? " zweit" : ""}" name="weiter" value="${escape(pfad)}">${escape(text)}</button>`).join("")}</form>`;
}

/** Note on top of a translated legal text; the words for the binding German version are the button of a POST form. */
export function sprachHinweis(davor: string, wort: string, danach: string, pfad: string): string {
  return `<form method="post" action="/sprache" class="hinweis sprach-hinweis"><input type="hidden" name="zu" value="de"><input type="hidden" name="weiter" value="${escape(pfad)}">${davor}<button lang="de">${wort}</button>${danach}</form>`;
}

export function seite(titel: string, inhalt: string, neuLadenSekunden = 0, kontoBereich?: string): string {
  // Collect only the controlled markup emitted by hilfe(), after access checks have built this page.
  // One icon next to the title replaces separate rows for every contextual explanation.
  const hinweise: string[] = [];
  inhalt = kachelSymbole(inhalt);
  inhalt = inhalt.replace(/<details class="hilfe"><summary aria-label="([^"]*)" title="[^"]*"><span aria-hidden="true">ℹ️<\/span><\/summary><p>([\s\S]*?)<\/p><\/details>/g, (_block, name, text) => {
    hinweise.push(`<p><strong>${name}</strong><br>${text}</p>`);
    return "";
  });
  const info = hinweise.length ? `<details class="seiten-hilfe"><summary aria-label="Hinweise zu ${escape(titel)}" title="Hinweise"><span aria-hidden="true">ℹ️</span></summary><div class="hilfe-inhalt">${hinweise.join("")}</div></details>` : "";
  const titelzeile = (h: string) => `<div class="seiten-titel">${h}${info}</div>`;
  // A page may bring its own back link (e.g. back to "Firma & Team"); then it replaces the default one.
  const eigenerZurueck = inhalt.trimStart().match(/^<p class="konto-zurueck">[\s\S]*?<\/p>/)?.[0] ?? "";
  if (eigenerZurueck) inhalt = inhalt.trimStart().slice(eigenerZurueck.length);
  let kopf = titelzeile(`<h1>${escape(titel)}</h1>`);
  // The landing page brings its own hero with the heading inside.
  if (inhalt.trimStart().startsWith('<section class="start-held')) kopf = "";
  else if (inhalt.trimStart().startsWith("<h1")) {
    kopf = "";
    inhalt = inhalt.replace(/<h1\b[^>]*>[\s\S]*?<\/h1>/, titelzeile);
  }
  return `<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
${neuLadenSekunden ? `<meta http-equiv="refresh" content="${neuLadenSekunden}">` : ""}
<title>${escape(seitenTitel(titel))}</title>
${grundTags(titel)}
<link rel="manifest" href="/manifest.webmanifest">
<link rel="me" href="https://mastodon.social/@crewtender">
<link rel="icon" href="/icon-v2-192.png">
<link rel="apple-touch-icon" href="/icon-v2-192.png">
<meta name="theme-color" content="#1f5f8b">
<script src="/app.js" defer></script>
<link rel="stylesheet" href="${STIL_PFAD}">
</head>
<body><main>
${kontoBereich !== undefined ? `<header class="konto-kopf"><a class="konto-marke" href="/konto">${ZEICHEN}<span><strong>Crewtender</strong><small>WP Digital Ranger</small></span></a><div class="konto-aktionen"><button type="button" class="thema-knopf zweit" data-thema-wechsel aria-label="Aussehen wechseln: Hell, Dunkel, Technisch" title="Aussehen wechseln">${symbol("palette", 22)}</button><a class="profil-icon" href="/konto/profil" aria-label="Mein Profil" title="Mein Profil"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 21v-2a8 8 0 0 1 16 0v2"/></svg></a></div></header>` : `<header class="oeffentlich-kopf"><a class="oeffentlich-marke" href="/">${ZEICHEN}<strong>Crewtender</strong></a><div class="konto-aktionen"><button type="button" class="thema-knopf zweit" data-thema-wechsel aria-label="Aussehen wechseln: Hell, Dunkel, Technisch" title="Aussehen wechseln">${symbol("palette", 22)}</button><a class="oeffentlich-login" href="/konto">Anmelden</a></div></header>`}
${eigenerZurueck || (kontoBereich ? `<p class="konto-zurueck"><a href="/konto" aria-label="Zur Übersicht" title="Zur Übersicht"><span aria-hidden="true">←</span></a></p>` : "")}
${kopf}
${inhalt.replace(/<table(\s[^>]*)?>/g, '<div class="tabelle"><table$1>').replace(/<\/table>/g, "</table></div>")}
<p class="klein">WP Digital Ranger · <a href="/preise">Preise</a> · <a href="/impressum">Impressum</a> · <a href="/hilfe">Hilfe</a> · <a href="/kontakt">Kontakt</a> · <a href="/partner">Partner werden</a> · <a href="/datenschutz">Datenschutz</a> · <a href="/nutzungsbedingungen">Nutzungsbedingungen</a> · <a href="/avv">Auftragsverarbeitung</a> · <a href="https://www.ki-syndikat.de" rel="noopener">Gelistet bei KI-Syndikat</a></p>
</main>${kontoBereich !== undefined ? kontoNavigation(kontoBereich) : ""}</body>
</html>`;
}

export function kontoNavigation(aktiv: string): string {
  return `<nav class="konto-nav" aria-label="Konto-Navigation">${[["", "haus", "Übersicht"], ["treffer", "suche", "Treffer"], ["fristen", "glocke", "Fristen"], ["einstellungen", "raster", "Mehr"]].map(([pfad, icon, text]) => `<a href="/konto${pfad ? `/${pfad}` : ""}"${aktiv === pfad ? ' aria-current="page"' : ""}>${symbol(icon, 23)}<span>${text}</span></a>`).join("")}</nav>`;
}

export function escape(s: string): string {
  return s.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
}

/** Small, collapsed plain-language explanation for a screen or action. */
export function hilfe(titel: string, text: string): string {
  return `<details class="hilfe"><summary aria-label="${escape(titel)}" title="${escape(titel)}"><span aria-hidden="true">ℹ️</span></summary><p>${escape(text)}</p></details>`;
}

/** Model output may contain text from the documents: escape all HTML, allow only http(s) links. */
export function markdown(md: string): string {
  // The fixed heading of the Steckbrief (an anchor the app parses) reads from Crewtender' point of view; firms see "zu euch".
  md = md.replace(/^(#+\s*)Passt das zum Kunden\?/gm, "$1Passt das zu euch?");
  const safe = md.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
  return stapeln(marked.parse(safe, {
    async: false,
    walkTokens(token) {
      if (token.type === "link" && !/^https?:\/\//i.test(token.href)) token.href = "#";
    },
  }) as string);
}

/** Gives each table cell its column heading (data-label), so the phone can show rows as stacked cards. */
export function stapeln(html: string): string {
  return html.replace(/<table>([\s\S]*?)<\/table>/g, (_t, inner: string) => {
    const kopf = [...(inner.match(/<thead>([\s\S]*?)<\/thead>/)?.[1] ?? "").matchAll(/<th[^>]*>([\s\S]*?)<\/th>/g)].map((m) => m[1].replace(/<[^>]+>/g, "").trim());
    const rumpf = inner.replace(/<tr>([\s\S]*?)<\/tr>/g, (_r, zellen: string) => {
      let i = 0;
      return `<tr>${zellen.replace(/<td([^>]*)>/g, (m, a: string) => (kopf[i] ? `<td${a} data-label="${kopf[i++].replace(/"/g, "&quot;")}">` : (i++, m)))}</tr>`;
    });
    return `<table class="stapel">${rumpf}</table>`;
  });
}
