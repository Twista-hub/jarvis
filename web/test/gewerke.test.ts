import { ANLEITUNGEN } from "../src/hilfecenter.ts";
import assert from "node:assert/strict";
import { test } from "node:test";
import { aufzaehlen, GEWERKE, gewerkSeite, LLMS, ROBOTS, sitemap, uebersichtGewerke } from "../src/gewerke.ts";

test("Gewerke-Seiten: 26 Gewerke, Zahlen, Beispiele, FAQ, Sitemap", () => {
  assert.equal(GEWERKE.length, 26);
  assert.equal(new Set(GEWERKE.map((g) => g.slug)).size, 26);
  for (const g of GEWERKE) assert.ok(g.cpv.every((c) => /^\d{2,8}$/.test(c)) && g.cpv.length <= 12, g.slug);
  const s = gewerkSeite(GEWERKE.find((g) => g.slug === "elektro")!, { monat: 512, offen: 140, beispiele: [{ titel: "Elektro <Schule>", auftraggeber: "Stadt X", ort: "Aachen", frist: "2026-11-20T10:00:00Z", link: "https://x" }] });
  assert.match(s, /<h1>Öffentliche Ausschreibungen für Elektroarbeiten<\/h1>/);
  assert.match(s, /<strong>512<\/strong><span>Ausschreibungen in den letzten 30 Tagen/);
  assert.ok(!s.includes("<Schule>"));
  assert.match(s, /"@type":"FAQPage"/);
  assert.match(s, /href="\/registrieren"[\s\S]*href="\/demo"/);
  assert.doesNotMatch(s, /href="\/ausschreibungen\/elektro"/, "keine Verlinkung auf sich selbst");
  assert.doesNotMatch(gewerkSeite(GEWERKE.find((g) => g.slug === "elektro")!, null), /gewerk-zahlen/, "ohne Zahlen keine leere Box");
  assert.match(s, /<strong>119<\/strong><span>neue pro Woche/, "512 in 30 Tagen ≈ 119 pro Woche");
  assert.match(s, /Und wenn der Auftrag da ist/);
  assert.match(s, /href="\/stundensatz-rechner"/);
  for (const g of GEWERKE) assert.ok((g.arten?.length ?? 0) >= 3, `${g.slug}: Unterkategorien`);
  assert.equal((uebersichtGewerke().match(/href="\/ausschreibungen\//g) ?? []).length, 26);
  const map = sitemap("https://app.example");
  assert.equal((map.match(/<loc>/g) ?? []).length, 93 + 7 + 16 + 26 * 16 + ANLEITUNGEN.length + 12 - 3); // − demo, privacy policy, imprint (noindex, 16.11.2026) // + /fragen and ten question pages (12.11.2026) // + Stundensatz-Rechner, Vergleich, 16 neue Gewerke; 26 Gewerke × 16 Bundesländer; 49 + je 11 französische, polnische, spanische, italienische Seiten + Preise, Kontakt, Partner, Partnerbedingungen, Hilfe-Center und Anleitungen
  assert.match(ROBOTS("https://app.example"), /Disallow: \/sprache\n/);
  const llms = LLMS("https://app.example");
  assert.match(llms, /^# Crewtender\n\n> /);
  assert.match(llms, /- \[Gebäudereinigung\]\(https:\/\/app\.example\/ausschreibungen\/gebaeudereinigung\): /);
  assert.match(llms, /Free 0 €, Basis 59 €, Pro 149 €, Business 399 €/);
  assert.doesNotMatch(llms, /undefined|\$\{/);
  assert.match(ROBOTS("https://app.example"), /Disallow: \/konto[\s\S]*Sitemap: https:\/\/app.example\/sitemap-seiten.xml/);
});

test("Französische Gewerke-Seiten: Inhalt, Quelle, hreflang, Sitemap, immer Französisch", async () => {
  const { METIERS, metiers, metierSeite, uebersichtMetiers } = await import("../src/gewerke-fr.ts");
  assert.equal(METIERS.length, 10);
  for (const m of METIERS) assert.ok(GEWERKE.some((g) => g.slug === m.de), `deutsches Gegenstück fehlt: ${m.de}`);
  const nett = METIERS.find((m) => m.slug === "nettoyage")!;
  const html = metierSeite(nett);
  assert.match(html, /<h1>Appels d&#39;offres publics de nettoyage/);
  assert.match(html, /Source : BOAMP, DILA \(Licence Ouverte 2\.0\)/);
  assert.match(html, /"@type":"FAQPage","inLanguage":"fr"/);
  assert.match(html, /<input type="hidden" name="zu" value="fr"><button class="knopf" name="weiter" value="\/registrieren">Trouver gratuitement des marchés adaptés<\/button><button class="knopf zweit" name="weiter" value="\/demo">/);
  assert.doesNotMatch(html, /href="\/sprache/, "keine Links mehr auf die Sprachumschaltung");
  assert.doesNotMatch(html, /href="\/fr\/appels-d-offres\/nettoyage"/, "nicht auf sich selbst verlinken");
  assert.match(uebersichtMetiers(), /href="\/fr\/appels-d-offres\/interim-travail-temporaire"/);
  const antwort = (h: string) => new Response(h, { headers: { "content-type": "text/html; charset=utf-8", "x-robots-tag": "noindex" } });
  const env = { SUPABASE_URL: "https://db.example", SUPABASE_KEY: "k" };
  const echt = globalThis.fetch;
  let gefragt: unknown = null;
  globalThis.fetch = (async (_u: string, init: RequestInit) => { gefragt = JSON.parse(String(init.body)); return Response.json({ monat: 1234, offen: 321, beispiele: [{ titel: "Nettoyage mairie", auftraggeber: "Ville de Lyon", ort: "Département 69", frist: "2026-11-20T11:00:00Z", link: "https://www.boamp.fr/pages/avis/?q=idweb:26-1" }, { titel: "Autre", auftraggeber: "X", ort: "", frist: null, link: "javascript:alert(1)" }] }); }) as typeof fetch;
  const r = (await metiers(new Request("https://app.example/fr/appels-d-offres/nettoyage"), env, "https://app.example", antwort))!;
  globalThis.fetch = echt;
  assert.deepEqual(gefragt, { praefixe: ["9091", "90919"] });
  assert.equal(r.headers.get("x-jv-sprache"), "fr");
  assert.equal(r.headers.get("x-robots-tag"), null);
  const seite = await r.text();
  assert.match(seite, /<html lang="fr"/);
  assert.match(seite, /hreflang="de" href="https:\/\/app.example\/ausschreibungen\/gebaeudereinigung"/);
  assert.match(seite, /rel="canonical" href="https:\/\/app.example\/fr\/appels-d-offres\/nettoyage"/);
  assert.match(seite, /<strong>1\u202f234<\/strong><span>appels d'offres sur les 30 derniers jours/);
  assert.match(seite, /<a href="https:\/\/www.boamp.fr\/pages\/avis\/\?q=idweb:26-1" rel="noopener nofollow">Nettoyage mairie<\/a>/);
  assert.match(seite, /Ville de Lyon · Département 69 · date limite 20\/11\/2026/);
  assert.doesNotMatch(seite, /javascript:/, "nur BOAMP-Links");
  assert.match(seite, /content="Appels d&#39;offres publics de nettoyage[^"]*1\u202f234 appels d&#39;offres sur les 30 derniers jours/);
  globalThis.fetch = (async () => { throw new Error("offline"); }) as typeof fetch;
  const ohne = await (await metiers(new Request("https://app.example/fr/appels-d-offres/menuiserie"), env, "https://app.example", antwort))!.text();
  globalThis.fetch = echt;
  assert.doesNotMatch(ohne, /class="gewerk-zahlen"/, "ohne Zahlen keine leere Box");
  assert.equal((await metiers(new Request("https://app.example/fr/appels-d-offres/gibtsnicht"), env, "https://app.example", antwort))!.status, 301);
  assert.equal(await metiers(new Request("https://app.example/fr"), env, "https://app.example", antwort), null);
  // Same prefix lists as the background cache in the migration.
  const { readFileSync } = await import("node:fs");
  const sql = readFileSync(new URL("../../supabase/migrations/20261102130000_boamp_bestand.sql", import.meta.url), "utf8");
  for (const m of METIERS) assert.ok(sql.includes(`('fr:${m.praefixe.join(",")}'`), `Cache-Schlüssel fehlt: ${m.slug}`);
  assert.match(sitemap("https://app.example"), /<loc>https:\/\/app.example\/fr\/appels-d-offres\/securite-gardiennage<\/loc>/);
});

test("Gewerk-Seiten nennen die Berufe, nach denen gesucht wird (Search Console 16.11.2026)", () => {
  assert.equal(aufzaehlen(["A"]), "A");
  assert.equal(aufzaehlen(["A", "B", "C"]), "A, B und C");
  for (const g of GEWERKE) {
    assert.ok(g.berufe.length >= 3, `${g.slug}: Berufe fehlen`);
    assert.match(g.titel, /^Ausschreibungen für /, g.slug);
    assert.ok(g.titel.length <= 75, `${g.slug}: Titel zu lang (${g.titel.length})`);
    const h = gewerkSeite(g, { monat: 12, offen: 5, beispiele: [{ titel: "Beispiel", auftraggeber: "Stadt", ort: "Köln", frist: null, link: "" }] });
    assert.ok(h.includes(`Diese Seite ist für ${aufzaehlen(g.berufe)}, die öffentliche Aufträge suchen.`), g.slug);
    assert.ok(h.includes(`<h2>Aktuelle Ausschreibungen für ${aufzaehlen(g.berufe.slice(0, 2))} (Auswahl)</h2>`), g.slug);
  }
  const shk = GEWERKE.find((g) => g.slug === "sanitaer-heizung-lueftung")!;
  assert.ok(shk.titel.includes("Heizungsbauer") && shk.titel.includes("Klempner"));
});
