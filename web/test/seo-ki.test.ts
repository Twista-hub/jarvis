// Search engines and AI assistants (08.12.2026): structured data, short place names, breadcrumbs, the style sheet as
// its own cached file, and the IndexNow key file.
import assert from "node:assert/strict";
import { test } from "node:test";
import { appJsonld, brotkrumen, ortKurz, startJsonld } from "../src/seo.ts";
import { PLAENE } from "../src/plaene.ts";
import { statisch } from "../src/app.ts";
import { STIL_CSS, STIL_PFAD } from "../src/stil.ts";
import { gewerke, INDEXNOW_SCHLUESSEL } from "../src/gewerke.ts";

test("Strukturdaten: Firma und App mit Preisen aus der Preisliste", () => {
  const app = appJsonld(PLAENE);
  assert.equal(app["@type"], "SoftwareApplication");
  assert.deepEqual(app.offers.map((o: { name: string; price: string }) => [o.name, o.price]), PLAENE.map((p) => [p.name, p.monat.toFixed(2)]));
  assert.ok(app.offers.every((o: { priceCurrency: string }) => o.priceCurrency === "EUR"));
  const start = startJsonld(PLAENE);
  assert.equal(start["@graph"][0]["@type"], "Organization");
  assert.equal(start["@graph"][1].offers.length, PLAENE.length);
  assert.doesNotMatch(JSON.stringify(start), /undefined|NaN/);
});

test("Ort ohne Wiederholungen, Brotkrumen als BreadcrumbList", () => {
  assert.equal(ortKurz("Köln · Köln · Nordrhein-Westfalen · Köln"), "Köln · Nordrhein-Westfalen");
  assert.equal(ortKurz("Berlin"), "Berlin");
  const b = brotkrumen([["Ausschreibungen", "/ausschreibungen"], ["Gebäudereinigung", "/ausschreibungen/gebaeudereinigung"]]);
  const ld = JSON.parse(/<script type="application\/ld\+json">([\s\S]*)<\/script>/.exec(b)![1]);
  assert.equal(ld["@type"], "BreadcrumbList");
  assert.deepEqual(ld.itemListElement.map((x: { position: number }) => x.position), [1, 2]);
  assert.match(ld.itemListElement[1].item, /\/ausschreibungen\/gebaeudereinigung$/);
});

test("Stil-Datei: eigene Adresse mit Prüfsumme, ein Jahr im Zwischenspeicher", async () => {
  const r = statisch(STIL_PFAD)!;
  assert.equal(r.status, 200);
  assert.match(r.headers.get("content-type")!, /^text\/css/);
  assert.match(r.headers.get("cache-control")!, /max-age=31536000, immutable/);
  assert.equal(await r.text(), STIL_CSS);
  assert.ok(STIL_CSS.length > 10000);
  assert.equal(statisch("/stil-alt.css"), null, "alte Prüfsumme gibt es nicht");
});

test("IndexNow: Schlüsseldatei liegt unter der eigenen Adresse", async () => {
  assert.match(INDEXNOW_SCHLUESSEL, /^[a-f0-9]{32}$/);
  const r = (await gewerke(new Request(`https://crewtender.eu/${INDEXNOW_SCHLUESSEL}.txt`), { SUPABASE_URL: "https://x.test", SUPABASE_KEY: "k" }, "https://crewtender.eu", (h) => new Response(h)))!;
  assert.equal(r.status, 200);
  assert.equal(await r.text(), INDEXNOW_SCHLUESSEL);
});
