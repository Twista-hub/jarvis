import assert from "node:assert/strict";
import { test } from "node:test";
import { importierbar, nachholLimit, releaseBloecke, normalisiereBlock, wiederholen, exportTage } from "../src/katalog-plan.ts";
import { normalisieren } from "../src/katalog-daten.ts";

test("Nachholung ist begrenzt und bekommt einen eigenen ausdrücklichen Modus", () => {
  assert.equal(wiederholen({ nachholen: true }), false);
  assert.equal(wiederholen({ wiederholen: "true" }), false);
  assert.equal(wiederholen({ wiederholen: true }), true);
  assert.equal(nachholLimit({}), 6);
  assert.equal(nachholLimit({ nachholen: true }), 60);
  assert.equal(nachholLimit({ nachholen: "true" }), 6);
});

test("Nur abgeschlossene Exporttage abfragen; Vortag am UTC-Jahreswechsel nur einmal", () => {
  assert.deepEqual(exportTage("2027-01-01", ["2026-12-31", "2026-12-30", "2027-01-01", "2027-01-02"]), ["2026-12-31", "2026-12-30"]);
});

test("Einzeldateien eines Tages werden zu echten 40er-Datenbankblöcken gebündelt", () => {
  const dateien = Array.from({ length: 83 }, (_, i) => new TextEncoder().encode(JSON.stringify({ license: "https://creativecommons.org/publicdomain/zero/1.0/", releases: [{ id: i }] })));
  const blocks = [...releaseBloecke(dateien)];
  assert.deepEqual(blocks.map((b) => b.length), [40, 40, 3]);
  assert.deepEqual(blocks.flat().map((r) => r.id), Array.from({ length: 83 }, (_, i) => i));
  assert.throws(() => [...releaseBloecke([new TextEncoder().encode('{"license":"Unbekannt","releases":[]}')])], /CC0/);
});

test("Neue erledigte Verfahren verbrauchen keine Plätze; bekannte Verfahren erhalten Abschlussmeldungen", async () => {
  const n = (await normalisieren({ ocid: "test", tender: { title: "Test", status: "awarded" } }, "2026-10-31"))!;
  assert.equal(importierbar(n, false), false);
  assert.equal(importierbar(n, true), true);
  assert.equal(importierbar({ ...n, status: "offen", frist: "2100-01-01" }, false), true);
  assert.equal(importierbar({ ...n, status: "offen", frist: "2000-01-01" }, false), false);
});

test("Eine Teiländerung im gleichen Block sieht den zuvor normalisierten Grunddatensatz", async () => {
  const batch = await normalisiereBlock([
    { ocid: "gleich", date: "2026-10-30T10:00:00Z", tag: ["tender"], tender: { title: "Fliesenarbeiten", description: "Originale Leistungsbeschreibung" } },
    { ocid: "gleich", date: "2026-10-31T10:00:00Z", tag: ["tenderCancellation"] },
  ], new Map(), "2026-10-31");
  assert.equal(batch.length, 2);
  assert.equal(batch[1].status, "aufgehoben");
  assert.equal(batch[1].titel, "Fliesenarbeiten");
  assert.equal(batch[1].beschreibung, "Originale Leistungsbeschreibung");
});

test("Große erledigte Verfahren blockieren nicht; große offene Einträge werden gekürzt aufgenommen", async () => {
  const zuGross: string[] = [];
  const lose = Array.from({ length: 299 }, (_, i) => ({ id: `LOT-${i + 1}`, title: `Los ${i + 1} Wirkstoff`, description: "Lieferung nach Rahmenvertrag. ".repeat(40), value: { amount: 1000 + i, currency: "EUR" }, tenderPeriod: { endDate: "2099-01-15T10:00:00Z" }, contractPeriod: { endDate: "2101-12-31T00:00:00Z" } }));
  const items = lose.slice(0, 120).map((l, i) => ({ id: String(i + 1), description: "Position ".repeat(60), classification: { scheme: "CPV", id: "90911200-8" }, deliveryAddress: { postalCode: "52062", locality: "Aachen" }, relatedLot: l.id }));
  const batch = await normalisiereBlock([
    { ocid: "erledigt", tag: ["award"], tender: { title: "Abgeschlossen", status: "complete" }, contracts: [{ id: "1", description: "x".repeat(100001) }] },
    { ocid: "gross", id: "n-1", date: "2026-12-02T08:00:00Z", tag: ["tender"], tender: { title: "Facility Management – Regionalzentren", description: "Leistung", value: { amount: 5000000, currency: "EUR" }, lots: lose, items, documents: Array.from({ length: 12 }, (_, i) => ({ id: String(i), url: `https://vergabe.example/unterlagen/${i}` })) } },
    { ocid: "riesig", tag: ["tender"], tender: { title: "Nicht kürzbar", enquiryPeriod: { endDate: "x".repeat(100001) } } },
    { ocid: "klein", tag: ["tender"], tender: { title: "Kleiner Auftrag" } },
  ], new Map(), "2026-10-31", zuGross);
  assert.deepEqual(zuGross, ["bks:riesig"], "nur was auch gekürzt zu groß ist, wird ausgelassen");
  assert.deepEqual(batch.map((n) => n.id), ["bks:gross", "bks:klein"]);
  const g = batch[0];
  assert.ok(JSON.stringify(g.roh).length < 100000, `Rohdaten ${JSON.stringify(g.roh).length} Zeichen`);
  assert.equal(g.roh._gekuerzt, true);
  assert.equal(batch[1].roh._gekuerzt, undefined, "kleine Bekanntmachungen bleiben unverändert");
  // What the app reads from the raw data is still there.
  assert.equal(g.roh.tender.value.amount, 5000000);
  assert.equal(g.roh.tender.lots[0].id, "LOT-1");
  assert.equal(g.roh.tender.lots[0].contractPeriod.endDate, "2101-12-31T00:00:00Z");
  assert.equal(g.roh.tender.lots[0].value.amount, 1000);
  assert.equal(g.roh.tender.items[0].classification.id, "90911200-8");
  assert.equal(g.roh.tender.items[0].deliveryAddress.postalCode, "52062");
  assert.equal(g.roh.tender.items[0].description, undefined);
  assert.ok(g.roh.tender.documents.length <= 5);
  // Columns: deadline and CPV from the full notice, lot list bounded.
  assert.equal(g.frist, "2099-01-15T10:00:00.000Z");
  assert.deepEqual(g.cpv, ["90911200"]);
  assert.equal(g.lose.length, 100);
  assert.ok(g.lose[0].beschreibung.length <= 400);
  // Reading the same notice again gives the same version and the same shortened raw data: nothing to write.
  const wieder = await normalisiereBlock([{ ocid: "gross", id: "n-1", date: "2026-12-02T08:00:00Z", tag: ["tender"], tender: { title: "Facility Management – Regionalzentren", description: "Leistung", value: { amount: 5000000, currency: "EUR" }, lots: lose, items, documents: Array.from({ length: 12 }, (_, i) => ({ id: String(i), url: `https://vergabe.example/unterlagen/${i}` })) } }],
    new Map([["bks:gross", { roh: g.roh, quell_datum: g.quell_datum }]]), "2026-10-31", []);
  assert.equal(wieder[0].version, g.version);
  assert.deepEqual(JSON.parse(JSON.stringify(wieder[0].roh)), JSON.parse(JSON.stringify(g.roh)));
});
