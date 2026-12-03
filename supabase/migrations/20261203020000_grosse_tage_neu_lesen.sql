-- One-time (03.12.2026): the four daily exports whose very large notice was left out until now are read once more, so
-- that notice is taken in shortened (web/src/katalog-daten.ts kuerzen). The other notices of these days are unchanged
-- and are not written again (20261203010000). The collector marks the days as done afterwards.
update jarvis_katalog.exporte set fertig = false, versuche = 0, naechster_versuch = null
 where quelle = 'bks' and tag in ('2026-10-12', '2026-10-14', '2026-11-20', '2026-12-02');
