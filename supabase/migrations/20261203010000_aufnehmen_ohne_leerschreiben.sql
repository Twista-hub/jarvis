-- Catalogue import without empty rewrites (03.12.2026). Measured: the database gained about 11 MB a day, of which only
-- about 3 MB were new notices. Cause: four daily exports that each contain one notice above the size limit were never
-- marked as done, so the collector read them again every day, and this function rewrote every notice of those days
-- although nothing had changed (about 2,250 rows a day: 202,185 updates against 51,578 inserts since the start).
-- The collector now marks such days as done (web/src/katalog-worker.ts); here an unchanged notice is no longer written.
-- Everything else is the function from 20261030181644 unchanged.
create or replace function jarvis_katalog.aufnehmen(daten jsonb) returns integer
language plpgsql set search_path='' as $$
declare d jsonb; alt public.vergabekatalog; n public.vergabekatalog; anzahl integer:=0;
begin
 if jsonb_array_length(daten)>100 then raise exception 'Batch zu groß'; end if;
 for d in select value from jsonb_array_elements(daten) loop
  select * into n from jsonb_populate_record(null::public.vergabekatalog,d);
  if n.quelle<>'bks' or n.id<>'bks:'||n.quelle_id then raise exception 'Quelle nicht freigegeben'; end if;
  perform pg_advisory_xact_lock(hashtextextended(n.id,0));
  select * into alt from public.vergabekatalog where id=n.id for update;
  if found and alt.quell_datum>n.quell_datum then continue; end if;
  if found and alt.version=n.version then
   -- Same content as stored: write only what really differs. Before 03.12.2026 every re-read of a daily export
   -- rewrote all its notices unchanged (row, raw data and 14 index entries each), which was the main source of the
   -- database's daily growth.
   if coalesce((alt.roh->>'_schlank')::boolean,false) then
    -- Shrunk raw data of a closed notice stays shrunk; only the newest notice id and date move on.
    if n.quell_datum>alt.quell_datum then
     update public.vergabekatalog set quell_datum=n.quell_datum,roh=alt.roh||jsonb_strip_nulls(jsonb_build_object('id',n.roh->'id','date',n.roh->'date')),abgerufen=now() where id=n.id;
    end if;
   elsif n.quell_datum>alt.quell_datum or alt.roh is distinct from n.roh then
    update public.vergabekatalog set quell_datum=n.quell_datum,roh=n.roh,abgerufen=now() where id=n.id;
   end if;
   continue;
  end if;
  if found then
   insert into public.katalog_aenderungen(katalog_id,version,details)
   values(n.id,n.version,jsonb_build_object('frist_vorher',alt.frist,'frist_neu',n.frist,'status_vorher',alt.status,'status_neu',n.status,'leistungen_geaendert',alt.beschreibung<>n.beschreibung,'lose_geaendert',alt.lose<>n.lose)) on conflict do nothing;
  end if;
  insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,beschreibung,link,auftraggeber,auftraggeber_id,ort,plz,cpv,frist,status,lose,bedarf,zuschlaege,vertragsende,roh)
  values(n.id,n.quelle,n.quelle_id,n.version,n.quell_datum,n.titel,n.beschreibung,n.link,n.auftraggeber,n.auftraggeber_id,n.ort,n.plz,n.cpv,n.frist,n.status,n.lose,n.bedarf,n.zuschlaege,n.vertragsende,n.roh)
  on conflict(id) do update set version=excluded.version,quell_datum=excluded.quell_datum,titel=excluded.titel,beschreibung=excluded.beschreibung,link=excluded.link,auftraggeber=excluded.auftraggeber,auftraggeber_id=excluded.auftraggeber_id,ort=excluded.ort,plz=excluded.plz,cpv=excluded.cpv,frist=excluded.frist,status=excluded.status,lose=excluded.lose,bedarf=excluded.bedarf,zuschlaege=excluded.zuschlaege,vertragsende=excluded.vertragsende,roh=excluded.roh,abgerufen=now(),geaendert=now();
  -- Keep customer workflow status intact; source status is displayed separately.
  update public.vorgaenge set frist=n.frist,link=n.link,katalog_id=n.id where katalog_id=n.id or (quelle_id=n.quelle_id and katalog_id is null);
  anzahl:=anzahl+1;
 end loop;
 return anzahl;
end $$;
revoke all on function jarvis_katalog.aufnehmen(jsonb) from public,anon,authenticated;
