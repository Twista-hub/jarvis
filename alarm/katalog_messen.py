"""Measure what makes the catalogue table grow (03.12.2026: the database gained about 11 MB a day, of which only
about 3 MB were new notices). Read-only. Run it twice some hours apart and compare: sizes of the table, its
out-of-line data (TOAST) and every index; counters of inserted, updated and deleted rows; when rows were last
written by the collector; and the collector's own record of the daily exports.

CLI: python3 katalog_messen.py
"""
from profile_db import verbinden

T = "public.vergabekatalog"


def main() -> None:
    with verbinden() as con:
        jetzt, db = con.execute("select now(), pg_database_size(current_database())").fetchone()
        print(f"MESSUNG {jetzt:%Y-%m-%d %H:%M} UTC: Datenbank {db / 1e6:.1f} MB")
        heap, toast, toast_idx = con.execute(f"""select pg_relation_size(c.oid), pg_relation_size(c.reltoastrelid),
            pg_indexes_size(c.reltoastrelid) from pg_class c where c.oid = '{T}'::regclass""").fetchone()
        print(f"GROESSE tabelle {heap / 1e6:.1f} MB, toast {toast / 1e6:.1f} MB, toast-index {toast_idx / 1e6:.1f} MB")
        for name, g in con.execute(f"select indexrelid::regclass::text, pg_relation_size(indexrelid) from pg_index where indrelid = '{T}'::regclass order by 2 desc").fetchall():
            print(f"INDEX {name} {g / 1e6:.1f} MB")
        for name, g in con.execute("""select n.nspname || '.' || c.relname, pg_total_relation_size(c.oid) from pg_class c join pg_namespace n on n.oid = c.relnamespace
                                      where c.relkind = 'r' and n.nspname not in ('pg_catalog', 'information_schema') order by 2 desc limit 8""").fetchall():
            print(f"TABELLE {name} {g / 1e6:.1f} MB")
        for art, sql in (("zeilen", f"relid = '{T}'::regclass"), ("toast", f"relid = (select reltoastrelid from pg_class where oid = '{T}'::regclass)")):
            r = con.execute(f"""select n_tup_ins, n_tup_upd, n_tup_hot_upd, n_tup_del, n_live_tup, n_dead_tup, autovacuum_count, vacuum_count,
                                       last_autovacuum, last_vacuum from pg_stat_all_tables where {sql}""").fetchone()
            print(f"ZAEHLER {art}: eingefügt {r[0]}, geändert {r[1]} (davon ohne Indexänderung {r[2]}), gelöscht {r[3]}, lebend {r[4]}, tot {r[5]}, "
                  f"autovacuum {r[6]}x zuletzt {r[8]:%d.%m. %H:%M}" if r[8] else f"ZAEHLER {art}: {r}")
        print("ZAEHLER seit:", con.execute("select stats_reset from pg_stat_database where datname = current_database()").fetchone()[0])
        # Other tables that are written a lot.
        for name, i, u, d in con.execute("""select schemaname || '.' || relname, n_tup_ins, n_tup_upd, n_tup_del from pg_stat_all_tables
                                            where schemaname not in ('pg_catalog', 'information_schema') order by n_tup_ins + n_tup_upd + n_tup_del desc limit 10""").fetchall():
            print(f"SCHREIBEN {name}: eingefügt {i}, geändert {u}, gelöscht {d}")
        # Rows the collector wrote in the last 48 hours: new or changed (geaendert) against rewritten unchanged.
        print("JE STUNDE (zuletzt vom Sammler geschrieben): Stunde, Zeilen, davon neu oder geändert, davon unverändert neu geschrieben")
        for st, n, neu in con.execute(f"""select date_trunc('hour', abgerufen), count(*), count(*) filter (where geaendert > abgerufen - interval '5 minutes')
                                          from {T} where abgerufen > now() - interval '48 hours' group by 1 order by 1""").fetchall():
            print(f"STUNDE {st:%d.%m. %H}h: {n}, neu/geändert {neu}, unverändert {n - neu}")
        print("JE TAG (wann zuletzt geschrieben / veröffentlicht):")
        for tag, n in con.execute(f"select abgerufen::date, count(*) from {T} group by 1 order by 1 desc limit 14").fetchall():
            print(f"GESCHRIEBEN {tag}: {n}")
        for tag, n, alt in con.execute(f"""select (quell_datum at time zone 'Europe/Berlin')::date, count(*), count(*) filter (where abgerufen > quell_datum + interval '3 days')
                                           from {T} where quell_datum > now() - interval '12 days' group by 1 order by 1 desc""").fetchall():
            print(f"VEROEFFENTLICHT {tag}: {n}, davon mehr als 3 Tage später noch einmal geschrieben {alt}")
        # The collector's record of the daily exports: a day that is not "fertig" is read and written again at every retry.
        zeit = lambda t: f"{t:%d.%m. %H:%M}" if t else "nie"  # noqa: E731
        print("EXPORTE je Zustand:", con.execute("select fertig, count(*), sum(versuche) from jarvis_katalog.exporte where quelle = 'bks' group by 1 order by 1").fetchall())
        for tag, versuche, zuletzt, naechster, n in con.execute(f"""select e.tag, e.versuche, e.zuletzt, e.naechster_versuch,
                (select count(*) from {T} k where (k.quell_datum at time zone 'UTC')::date = e.tag)
                from jarvis_katalog.exporte e where e.quelle = 'bks' and not e.fertig order by e.tag desc limit 40""").fetchall():
            print(f"OFFEN {tag}: Versuche {versuche}, zuletzt fertig {zeit(zuletzt)}, nächster Versuch {zeit(naechster)}, Bekanntmachungen dieses Tages im Katalog {n}")
        for tag, fertig, versuche, zuletzt, pruef, etag in con.execute("""select tag, fertig, versuche, zuletzt, left(coalesce(checksum, ''), 8), etag from jarvis_katalog.exporte
                                                                           where quelle = 'bks' order by tag desc limit 8""").fetchall():
            print(f"EXPORT {tag}: fertig {fertig}, Versuche {versuche}, zuletzt {zeit(zuletzt)}, Prüfsumme {pruef}, etag {etag}")
        print("QUELLE:", con.execute("select letzter_versuch, letzter_erfolg, rueckstand_tage, fehler from public.katalog_quellen where id = 'bks'").fetchone())


if __name__ == "__main__":
    main()
