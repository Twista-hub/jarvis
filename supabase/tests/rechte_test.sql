-- Local test of the firm/area/role rules. Run against an empty Postgres (see supabase/tests/README):
-- creates a minimal stand-in for Supabase's auth schema, applies the migrations and checks who sees what.
\set ON_ERROR_STOP on
create extension if not exists pgcrypto;
do $$ begin create role authenticated nologin; exception when duplicate_object then null; end $$;
do $$ begin create role anon nologin; exception when duplicate_object then null; end $$;
create schema auth;
create table auth.users (id uuid primary key, email text, raw_user_meta_data jsonb, last_sign_in_at timestamptz);
create function auth.uid() returns uuid language sql stable as $$ select coalesce(nullif(current_setting('test.uid', true), ''), nullif(current_setting('request.jwt.claim.sub', true), ''))::uuid $$;
grant usage on schema auth to authenticated;
-- Like Supabase: new tables in public get all table rights for authenticated (a migration's revoke then applies).
alter default privileges in schema public grant select, insert, update, delete on tables to authenticated;
\ir ../migrations/20261029120000_firmen_und_rechte.sql
\ir ../migrations/20261030010000_firmen_freigabe.sql
\ir ../migrations/20261030200000_einrichtung.sql
\ir ../migrations/20261030210000_benachrichtigungen.sql
\ir ../migrations/20261030220000_push.sql
\ir ../migrations/20261030141331_mitarbeiter_freigaben_angebote.sql
\ir ../migrations/20261030230000_angebotsfreigabe_abgabe.sql
\ir ../migrations/20261031000000_registrierung.sql
\ir ../migrations/20261031010000_selbst_freischalten.sql
\ir ../migrations/20261031020000_personal.sql
\ir ../migrations/20261031030000_einsaetze.sql
\ir ../migrations/20261031040000_standortleitung_qualifikationen.sql
\ir ../migrations/20261031050000_personal_tarifvertraege.sql
\ir ../migrations/20261030181644_vergabekatalog.sql
\ir ../migrations/20261031060000_einsatzplaene.sql
\ir ../migrations/20261031070000_tarifkatalog_branchen.sql
\ir ../migrations/20261031080000_onboarding_firmenwebsite_suchprofil.sql
\ir ../migrations/20261031090000_angebotsabgabe_verfasser_bei_kontoloeschung.sql
\ir ../migrations/20261031110000_dachdecker_mindestlohn.sql
\ir ../migrations/20261031120000_tarifliche_mindestentgelte_pflege_reinigung.sql
\ir ../migrations/20261031130000_geruestbau_mindestlohn.sql
\ir ../migrations/20261031140000_weitere_branchenmindestentgelte.sql
\ir ../migrations/20261030224121_kaufverantwortung.sql
\ir ../migrations/20261031150000_kontoloeschung_inhaber.sql
\ir ../migrations/20261031160636_firmenpruefung_testbudget.sql
\ir ../migrations/20261031180000_ki_tageslimit_10_euro.sql
\ir ../migrations/20261101000000_ki_offene_reservierungen.sql
\ir ../migrations/20261101010000_vorgaenge_entfernung_fragefrist.sql
\ir ../migrations/20261101020000_vorgang_notizen.sql
\ir ../migrations/20261101030000_eigene_termine_kalenderabo.sql
\ir ../migrations/20261101040000_unterlagen_ordner_referenzen.sql
\ir ../migrations/20261101050000_kalkulationsprofile_zuschlagvergleich.sql
\ir ../migrations/20261101060000_zuschlag_vergleich_robust.sql
\ir ../migrations/20261101070000_team_abwesenheit_kontakt_protokoll.sql
\ir ../migrations/20261101080000_suchprofil_filter_vorschau.sql
\ir ../migrations/20261101090000_einstellungen_konto.sql
\ir ../migrations/20261101100000_aueg_ueberlassungen.sql
\ir ../migrations/20261101110000_foerderung_radar.sql
\ir ../migrations/20261101120000_auftraege_auftraggeber_auswertung.sql
\ir ../migrations/20261101130000_textbausteine_leistungsverzeichnis.sql
\ir ../migrations/20261101140000_termine_partner_disposition.sql
\ir ../migrations/20261101150000_firmenprofil_personalakte.sql
\ir ../migrations/20261101160000_team_vertretung_aufgaben_selbstpflege.sql
\ir ../migrations/20261101170000_stunden_schichten_brett_fristen.sql
\ir ../migrations/20261101180000_kunden_leistungsnachweis_ausfall.sql
\ir ../migrations/20261101190000_psa_bewerber_checklisten_urlaub_bewertung.sql
\ir ../migrations/20261101200000_abrechnung_lohn_stempel_selbstbedienung.sql
\ir ../migrations/20261101210000_betreiber_konto_loeschen.sql
\ir ../migrations/20261101220000_betreiber_push_anmeldung.sql
\ir ../migrations/20261102080000_fehler_alarm.sql
\ir ../migrations/20261102090000_gewerk_statistik.sql
\ir ../migrations/20261102100000_gewerk_cache.sql
\ir ../migrations/20261102110000_gewerk_offen.sql
\ir ../migrations/20261102120000_us_bieterprofil.sql
\ir ../migrations/20261102130000_boamp_bestand.sql
\ir ../migrations/20261102150000_ausland_bestand.sql
\ir ../migrations/20261103010000_ausland_bestand_italien.sql
\ir ../migrations/20261103020000_rechnungen_mahnwesen.sql
\ir ../migrations/20261103030000_rechnungsvorlagen.sql
\ir ../migrations/20261103040000_rundgang_wachbuch.sql
\ir ../migrations/20261103050000_belege.sql
\ir ../migrations/20261103060000_kundenportal.sql
\ir ../migrations/20261103070000_datev.sql
\ir ../migrations/20261103080000_auftragsboerse.sql
\ir ../migrations/20261103090000_nachkalkulation.sql
\ir ../migrations/20261103100000_team_chat.sql
\ir ../migrations/20261103110000_rechnungen_gobd.sql
\ir ../migrations/20261103120000_datenschutz_ausfall_portal_link.sql
\ir ../migrations/20261103130000_land_der_firma.sql
\ir ../migrations/20261103140000_leser_rundgang_rechte.sql
\ir ../migrations/20261103150000_personal_aufbewahrung.sql
\ir ../migrations/20261103160000_arbzg_schicht_uebernehmen.sql
\ir ../migrations/20261103170000_zeitarbeit_tarif.sql
\ir ../migrations/20261103180000_belege_storno.sql
\ir ../migrations/20261103190000_rechnungen_13b.sql
\ir ../migrations/20261103200000_probezeit_ki_budget.sql
\ir ../migrations/20261103210000_rechnungsvorlage.sql
\ir ../migrations/20261103220000_loeschfristen.sql
\ir ../migrations/20261103230000_leitweg_id.sql
\ir ../migrations/20261103240000_portal_ablauf.sql
\ir ../migrations/20261103250000_bewerber_fristen.sql
\ir ../migrations/20261103260000_firmendaten_export.sql
\ir ../migrations/20261103270000_unterweisung_archiv.sql
\ir ../migrations/20261103280000_ki_protokoll.sql
\ir ../migrations/20261103290000_protokoll_datensparsam.sql
\ir ../migrations/20261103300000_betreiber_firmen.sql
\ir ../migrations/20261103310000_betreiber_rechnungen.sql
\ir ../migrations/20261103320000_arbeitstage.sql
\ir ../migrations/20261105010000_katalog_suche_schneller.sql
\ir ../migrations/20261106010000_ki_planbudget.sql
\ir ../migrations/20261106020000_demo_katalog.sql
\ir ../migrations/20261106030000_social_posts.sql
\ir ../migrations/20261106040000_katalog_roh_schlank.sql
\ir ../migrations/20261107010000_stripe_abos.sql
\ir ../migrations/20261107020000_plan_grenzen.sql
\ir ../migrations/20261107030000_probe_erinnerungen.sql
\ir ../migrations/20261107040000_zusatzkaeufe.sql
\ir ../migrations/20261108010000_ki_monatsbudget_90.sql
\ir ../migrations/20261108020000_belege_rechtspruefung.sql
\ir ../migrations/20261108030000_abo_meldungen.sql
\ir ../migrations/20261108040000_ki_inaktiv.sql
\ir ../migrations/20261108050000_willkommen_mails.sql
\ir ../migrations/20261108060000_gratistopf_20.sql
\ir ../migrations/20261108070000_belege_erechnung.sql
\ir ../migrations/20261108080000_rechnung_land.sql
\ir ../migrations/20261108090000_kunden_privat.sql
\ir ../migrations/20261108100000_social_slots.sql
\ir ../migrations/20261108110000_spesen_pauschalen.sql
\ir ../migrations/20261108120000_personal_sensibel.sql
\ir ../migrations/20261108130000_umsatz_extern.sql
\ir ../migrations/20261108140000_belege_datev.sql
\ir ../migrations/20261108150000_reverse_charge_eu.sql
\ir ../migrations/20261108160000_leistungstext.sql
\ir ../migrations/20261108170000_nachweise_ohne_kopie.sql
\ir ../migrations/20261108180000_loeschfrist_personal.sql
\ir ../migrations/20261108190000_standort_bundesland.sql
\ir ../migrations/20261108200000_abwesenheit_gruende.sql
\ir ../migrations/20261108210000_nachkalkulation_ausfall.sql
\ir ../migrations/20261108220000_empfehlungsprogramm.sql
\ir ../migrations/20261108230000_seo_seiten.sql
\ir ../migrations/20261108240000_sitemap_json.sql
\ir ../migrations/20261108250000_auftraggeber_oeffentlich.sql
\ir ../migrations/20261108260000_auftraggeber_nach_name.sql
\ir ../migrations/20261108270000_auftraggeber_zahlen.sql
\ir ../migrations/20261108280000_auftraggeber_schluessel.sql
\ir ../migrations/20261108290000_sitemap_cache.sql
\ir ../migrations/20261108300000_herkunft.sql
\ir ../migrations/20261109010000_start_zahlen.sql
\ir ../migrations/20261109020000_start_beispiel.sql
\ir ../migrations/20261109030000_start_beispiel_lesbar.sql
\ir ../migrations/20261109040000_alarm_pause_vorschau.sql
\ir ../migrations/20261109050000_gewerke_neu.sql
\ir ../migrations/20261109060000_pro_30_einsatzkraefte.sql
\ir ../migrations/20261109070000_provision_storno.sql
\ir ../migrations/20261109080000_katalog_statistik_cache.sql
\ir ../migrations/20261109090000_bekanntmachung_links.sql
\ir ../migrations/20261109100000_bekanntmachung_links_national.sql
\ir ../migrations/20261110000000_bekanntmachung_links_ocid.sql
\ir ../migrations/20261110010000_portal_startseiten_links.sql
\ir ../migrations/20261110020000_alarm_pause_eigene.sql
\ir ../migrations/20261110030000_betreiber_betrieb.sql
\ir ../migrations/20261110040000_such_abos.sql
\ir ../migrations/20261111010000_besuche_tag.sql
\ir ../migrations/20261116010000_gewerk_land_belegt.sql
\ir ../migrations/20261124010000_ortssuche.sql
\ir ../migrations/20261124020000_ortssuche_plz.sql
\ir ../migrations/20261126010000_social_meta.sql
\ir ../migrations/20261203010000_aufnehmen_ohne_leerschreiben.sql
\ir ../migrations/20261203020000_grosse_tage_neu_lesen.sql
\ir ../migrations/20261208010000_auftraggeber_sitemap_duenn.sql
grant usage on schema public to authenticated;

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'chef@perlease.test'),
  ('00000000-0000-0000-0000-00000000000b', 'berlin@perlease.test'),
  ('00000000-0000-0000-0000-00000000000c', 'fremd@andere.test');

insert into public.freigaben (email) values ('chef@perlease.test');

create function test_als(u text) returns void language sql as $$ select set_config('test.uid', u, false) $$;
create function pruefe(ok boolean, was text) returns void language plpgsql as $$
begin if not coalesce(ok, false) then raise exception 'FEHLER: %', was; end if; raise notice 'ok: %', was; end $$;

set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select public.firma_anlegen('Perlease GmbH') as firma \gset
select set_config('test.firma', :'firma', false);
insert into public.bereiche (firma_id, name) values (:'firma', 'Berlin') returning id as berlin \gset
insert into public.bereiche (firma_id, parent_id, name, art) values (:'firma', :'berlin', 'Berlin Messe', 'team') returning id as messe \gset
insert into public.bereiche (firma_id, name) values (:'firma', 'Hamburg') returning id as hamburg \gset
insert into public.vorgaenge (firma_id, bereich_id, titel) values (:'firma', :'messe', 'Messe-Catering ITB'), (:'firma', :'hamburg', 'Hotel Hamburg'), (:'firma', null, 'Bundesweit');
insert into public.einladungen (firma_id, email, rolle, bereich_ids, token_hash)
  values (:'firma', 'berlin@perlease.test', 'bearbeiter', array[:'berlin']::uuid[], encode(sha256(convert_to('geheim', 'UTF8')), 'hex'));
select pruefe(public.nutzer_zaehlen(:'firma') = 1, 'Inhaber zählt als 1 Nutzer');

-- Someone who signed up on their own gets their own firm in the free plan, without seeing others.
reset role;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-00000000000e', 'selbst@neu.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000e');
select public.firma_anlegen('Selbst GmbH') as selbst \gset
select pruefe((select paket = 'kostenlos' from public.firmen where id = :'selbst'), 'Eigene Firma im kostenlosen Tarif');
select pruefe((select count(*) = 1 from public.firmen), 'Neue Firma sieht nur sich selbst');
select pruefe(not exists (select 1 from public.freigaben), 'Freigaben sind nicht lesbar');


-- Berlin employee accepts the invitation and sees Berlin (incl. sub-team) and firm-wide items, not Hamburg.
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(public.einladung_annehmen('geheim') = :'firma', 'Einladung angenommen');
select pruefe((select count(*) from public.vorgaenge) = 2, 'Berlin sieht 2 Vorgänge');
select pruefe(not exists (select 1 from public.vorgaenge where titel = 'Hotel Hamburg'), 'Berlin sieht Hamburg nicht');
update public.vorgaenge set status = 'pruefen' where titel = 'Messe-Catering ITB';
select pruefe((select status from public.vorgaenge where titel = 'Messe-Catering ITB') = 'pruefen', 'Bearbeiter ändert Status');
select pruefe((select count(*) from public.einladungen) = 0, 'Bearbeiter sieht keine Einladungen');
do $$ begin
  insert into public.bereiche (firma_id, name) select firma_id, 'Heimlich' from public.mitglieder limit 1;
  raise exception 'FEHLER: Bearbeiter durfte Bereich anlegen';
exception when insufficient_privilege then raise notice 'ok: Bearbeiter darf keine Bereiche anlegen'; end $$;
do $$ begin
  update public.mitglieder set rolle = 'inhaber' where user_id = auth.uid();
  if exists (select 1 from public.mitglieder where user_id = auth.uid() and rolle = 'inhaber') then
    raise exception 'FEHLER: Bearbeiter hat sich selbst zum Inhaber gemacht'; end if;
  raise notice 'ok: Bearbeiter kann sich nicht hochstufen';
end $$;

-- Personnel pool: editors add people at their own locations only.
insert into public.personal (firma_id, bereich_id, vorname, berufe) values (:'firma', :'berlin', 'Eva', '{Servicekraft}');
select pruefe((select count(*) = 1 from public.personal), 'Bearbeiter trägt Personal in Berlin ein');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and name='Zeitarbeit GVP/DGB' and '2a'=any(gruppen)), 'Firma erhält GVP/DGB mit dokumentierten Entgeltgruppen');
select pruefe((select count(*) = 21 from public.firmen_tarifvertraege where firma_id=:'firma' and vorgegeben), 'Neue Firma erhält den quellengebundenen Startbestand einschließlich der ergänzten Mindestentgelte');
select pruefe((select count(*) = 1 from public.tarifkatalog where id='geruestbau-mindestlohn-2026' and aktiv and 'Gerüstbauer/in'=any(berufe) and gueltig_ab='2026-01-01' and gueltig_bis='2027-12-31'), 'Gerüstbau-Mindestlohn ist mit Branche, Beruf und Geltungszeitraum dokumentiert');
select pruefe((select count(*) = 2 from public.tarifkatalog_saetze where tarif_id='geruestbau-mindestlohn-2026' and einheit='Stunde'), 'Gerüstbau-Mindestlohn hat beide amtlichen Stichtagswerte');
select pruefe((select betrag=14.35 from public.tarifkatalog_saetze where tarif_id='geruestbau-mindestlohn-2026' and gueltig_ab='2026-01-01'), 'Gerüstbau-Mindestlohn 2026 stimmt mit § 2 TVMindestlohn Gerüstb 9 überein');
select pruefe((select betrag=14.90 from public.tarifkatalog_saetze where tarif_id='geruestbau-mindestlohn-2026' and gueltig_ab='2027-01-01'), 'Gerüstbau-Mindestlohn 2027 stimmt mit § 2 TVMindestlohn Gerüstb 9 überein');
select pruefe((select count(*)=2 from public.tarifkatalog_saetze where tarif_id='ausbildung-mindestentgelt-2026' and einheit='Stunde'), 'Aus- und Weiterbildungsmindestentgelt enthält beide 2026er Qualifikationsgruppen');
select pruefe((select betrag=20.24 from public.tarifkatalog_saetze where tarif_id='ausbildung-mindestentgelt-2026' and gruppe='Mindestlohn I · pädagogische Tätigkeit' and gueltig_ab='2026-01-01'), 'Ausbildungsmindestentgelt I stimmt mit der BMAS-Übersicht überein');
select pruefe((select count(*)=6 from public.tarifkatalog_saetze where tarif_id='luftsicherheit-flughaefen-2026' and einheit='Stunde'), 'Luftsicherheitsmindestentgelt enthält beide Stichtage für die erfassten Gruppen');
select pruefe((select betrag=24.09 from public.tarifkatalog_saetze where tarif_id='luftsicherheit-flughaefen-2026' and gruppe='Entgeltgruppe II · Luftsicherheitskontrollpersonal' and gueltig_ab='2026-04-01'), 'Luftsicherheitsmindestentgelt EG II stimmt mit dem 01.04.2026-Satz überein');
select pruefe((select count(*)=4 from public.tarifkatalog_saetze where tarif_id='elektrohandwerk-mindestentgelt-2025' and einheit='Stunde'), 'Elektrohandwerk-Mindestentgelt enthält alle vier vertraglichen Stichtage');
select pruefe((select betrag=14.93 from public.tarifkatalog_saetze where tarif_id='elektrohandwerk-mindestentgelt-2025' and gueltig_ab='2026-01-01'), 'Elektrohandwerk-Mindestentgelt 2026 stimmt mit der AVE-Bekanntmachung überein');
select pruefe((select count(*)=20 from public.tarifkatalog_saetze where tarif_id='bodenabfertigung-flughaefen-mindestentgelt-2025' and einheit='Stunde'), 'Bodenabfertigung enthält 10 AVE-Gruppen/Stufen an beiden Stichtagen');
select pruefe((select betrag=24.09 from public.tarifkatalog_saetze where tarif_id='bodenabfertigung-flughaefen-mindestentgelt-2025' and gruppe='EG 6 · Stufe 2' and gueltig_ab='2026-05-01'), 'Bodenabfertigung EG 6 Stufe 2 stimmt mit der AVE 2026 überein');
select pruefe(not exists (select 1 from public.tarifkatalog where id='bodenabfertigung-flughaefen-mindestentgelt-2025' and ('EG 1'=any(gruppen) or 'EG 8'=any(gruppen) or 'EG 9'=any(gruppen) or 'EG 10'=any(gruppen))), 'Von der AVE ausgenommene Bodenabfertigungsgruppen werden nicht angeboten');
select pruefe((select count(*)=2 from public.tarifkatalog_saetze where tarif_id='allgemeiner-mindestlohn-2026' and einheit='Stunde'), 'Allgemeiner Mindestlohn enthält die gültigen Stichtage 2026 und 2027');
select pruefe((select betrag=14.60 from public.tarifkatalog_saetze where tarif_id='allgemeiner-mindestlohn-2026' and gueltig_ab='2027-01-01'), 'Allgemeiner Mindestlohn 2027 stimmt mit MiLoV5 überein');
select pruefe((select tarifart='Gesetzlicher Mindestlohn' from public.tarifkatalog where id='allgemeiner-mindestlohn-2026'), 'Allgemeiner Mindestlohn ist als gesetzlicher statt als Branchenmindestlohn markiert');
select pruefe((select count(*)=3 from public.tarifkatalog_saetze where tarif_id='aue-lohnuntergrenze-2026' and einheit='Stunde'), 'AÜ-Lohnuntergrenze enthält alle drei gesetzlichen Stichtage');
select pruefe((select betrag=15.33 from public.tarifkatalog_saetze where tarif_id='aue-lohnuntergrenze-2026' and gueltig_ab='2026-09-01'), 'AÜ-Lohnuntergrenze September 2026 stimmt mit der 7. Verordnung überein');
reset role;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-00000000000f', 'tarif-trigger@perlease.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000f');
select public.firma_anlegen('Tarif-Trigger-Prüfung') as tarif_trigger_firma \gset
select pruefe((select count(*)=21 from public.firmen_tarifvertraege where firma_id=:'tarif_trigger_firma' and vorgegeben), 'Neu angelegte Firmen erhalten alle 21 geschützten Tarifauswahlen');
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and name='Elektrohandwerk NRW' and 'EG 12'=any(gruppen) and 'Elektriker/in'=any(berufe) and quelle_url like 'https://%'), 'Branchenvertrag hat Gruppen, Beruf und Quelle');
select pruefe((select cardinality(gruppen) = 38 from public.firmen_tarifvertraege where firma_id=:'firma' and name like 'Garten-, Landschaft%'), 'Tarif mit getrennten Lohn- und Gehaltsgruppen passt vollständig ins Schema');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and name like 'Maler-%' and tarifart='Branchenmindestlohn'), 'Branchenmindestlohn ist als solcher gekennzeichnet');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and katalog_id='dachdecker-mindestlohn-2026' and tarifart='Branchenmindestlohn' and cardinality(gruppen)=2 and 'Zimmerer/Zimmerin'=any(berufe)), 'Dachdecker-Mindestlohn wird firmengebunden mit Stufen und Berufsbezug bereitgestellt');
select pruefe((select count(*) = 4 from public.tarifkatalog_saetze where tarif_id='dachdecker-mindestlohn-2026' and einheit='Stunde'), 'Dachdecker-Mindestlöhne enthalten vier belegte Zeitwerte');
select pruefe((select betrag=14.96 from public.tarifkatalog_saetze where tarif_id='dachdecker-mindestlohn-2026' and gruppe='Mindestlohn 1 · ungelernt' and gueltig_ab='2026-01-01'), 'Dachdecker-Mindestlohn 1 stimmt mit der Rechtsnorm überein');
select pruefe((select betrag=16.60 from public.tarifkatalog_saetze where tarif_id='dachdecker-mindestlohn-2026' and gruppe='Mindestlohn 2 · gelernt/Geselle' and gueltig_ab='2026-01-01'), 'Dachdecker-Mindestlohn 2 stimmt mit der Rechtsnorm überein');
select pruefe((select betrag=17.10 from public.tarifkatalog_saetze where tarif_id='dachdecker-mindestlohn-2026' and gueltig_ab='2027-01-01'), 'Dachdecker-Mindestlohn 2027 ist als eigener Stichtag gespeichert');
select pruefe((select betrag=17.60 from public.tarifkatalog_saetze where tarif_id='dachdecker-mindestlohn-2026' and gueltig_ab='2028-01-01'), 'Dachdecker-Mindestlohn 2028 ist als eigener Stichtag gespeichert');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and katalog_id='pflege-mindestentgelt-2026' and cardinality(gruppen)=3 and gueltig_bis='2028-09-30'), 'Pflegemindestentgelt wird mit drei Qualifikationsstufen und Verordnungsende vorbelegt');
select pruefe((select count(*) = 6 from public.tarifkatalog_saetze where tarif_id='pflege-mindestentgelt-2026' and einheit='Stunde'), 'Pflegemindestentgelt enthält alle drei Stufen für 2026 und 2027');
select pruefe((select betrag=21.03 from public.tarifkatalog_saetze where tarif_id='pflege-mindestentgelt-2026' and gruppe='Pflegefachkraft' and gueltig_ab='2026-07-01'), 'Pflegemindestentgelt für Pflegefachkräfte stimmt mit der Verordnung überein');
select pruefe((select count(*) = 1 from public.firmen_tarifvertraege where firma_id=:'firma' and katalog_id='gebaeudereinigung-mindestlohn-de-2026' and cardinality(gruppen)=2 and gueltig_bis='2026-12-31'), 'Gebäudereinigungsmindestlohn wird national mit zwei belegten Lohngruppen und Ende vorbelegt');
select pruefe((select count(*) = 1 from public.tarifkatalog_saetze where tarif_id='gebaeudereinigung-mindestlohn-de-2026' and gruppe='LG 1 · Innen-/Unterhaltsreinigung' and betrag=15.00 and gueltig_ab='2026-01-01'), 'Reinigungsmindestlohn LG 1 stimmt mit der Verordnung überein');
select pruefe((select count(*) = 1 from public.tarifkatalog_saetze where tarif_id='gebaeudereinigung-mindestlohn-de-2026' and gruppe='LG 6 · Glas-/Fassadenreinigung' and betrag=18.40 and gueltig_ab='2026-01-01'), 'Reinigungsmindestlohn LG 6 stimmt mit der Verordnung überein');
select pruefe((select quelle_url='https://www.gesetze-im-internet.de/tvmindestlohn_maler_12/BJNR0B30B0025.html' and datenstatus='Originalquelle' and hinweis like '%30.06.2027%' from public.tarifkatalog where id='maler-gesellenmindestlohn-2026'), 'Maler-Mindestlohn verweist auf Rechtsnorm und Ablaufdatum');
select pruefe((select count(*) = 30 from public.tarifkatalog_saetze where tarif_id='aue-gvp-dgb-2026'), 'GVP/DGB-Löhne enthalten drei datierte Tabellen für EG 1–9');
select pruefe((select count(*) = 1 from public.tarifkatalog_saetze where tarif_id='maler-gesellenmindestlohn-2026' and betrag=16.13 and einheit='Stunde'), 'Maler-Mindestlohn hat Betrag und Einheit aus Quelle');
select pruefe(has_table_privilege('authenticated','public.tarifkatalog','select') and (select relrowsecurity from pg_class where oid='public.tarifkatalog'::regclass), 'Gemeinsamer Tarifkatalog hat Leserecht und RLS');
select pruefe(has_table_privilege('authenticated','public.tarifkatalog_saetze','select') and (select relrowsecurity from pg_class where oid='public.tarifkatalog_saetze'::regclass), 'Tarifwerte haben Leserecht und RLS');
do $$ begin
  insert into public.tarifkatalog(id,name,branche,region,tarifart,gruppenart,gruppen,quelle,quelle_url,geprueft_am,datenstatus,aktiv)
    values('test-mut','Fremde Änderung','Testbranche','Test','Tarifvertrag','Entgeltgruppe','{1}','Test','https://example.test','2026-10-30','Originalquelle',true);
  raise exception 'FEHLER: authentifizierter Nutzer ändert den gemeinsamen Tarifkatalog';
exception when insufficient_privilege then raise notice 'ok: gemeinsamer Tarifkatalog kann nicht geändert werden'; end $$;
insert into public.personal (firma_id, bereich_id, vorname, tarifvertrag_id, eg)
  select :'firma', :'berlin', 'Tarifkraft', id, '2a' from public.firmen_tarifvertraege where firma_id=:'firma' and name='Zeitarbeit GVP/DGB' and vorgegeben;
select pruefe((select count(*) = 1 from public.personal where vorname='Tarifkraft' and eg='2a'), 'Entgeltgruppe des gewählten Vertrags ist zulässig');
insert into public.personal (firma_id, bereich_id, vorname, tarifvertrag_id, eg)
  select :'firma', :'berlin', 'Dachdecker', id, 'Mindestlohn 2 · gelernt/Geselle' from public.firmen_tarifvertraege where firma_id=:'firma' and katalog_id='dachdecker-mindestlohn-2026';
select pruefe((select count(*) = 1 from public.personal where vorname='Dachdecker' and eg='Mindestlohn 2 · gelernt/Geselle'), 'Dachdecker-Mindestlohnstufe kann als vertragsgebundene Auswahl gespeichert werden');
insert into public.personal (firma_id, bereich_id, vorname, tarifvertrag_id, eg)
  select :'firma', :'berlin', 'Pflegefachkraft', id, 'Pflegefachkraft' from public.firmen_tarifvertraege where firma_id=:'firma' and katalog_id='pflege-mindestentgelt-2026';
select pruefe((select count(*) = 1 from public.personal where vorname='Pflegefachkraft' and eg='Pflegefachkraft'), 'Pflegemindestentgeltstufe kann als vertragsgebundene Auswahl gespeichert werden');
do $$ begin
  insert into public.personal (firma_id, bereich_id, vorname, tarifvertrag_id, eg)
    select current_setting('test.firma')::uuid, (select id from public.bereiche where name='Berlin'), 'Falsche Gruppe', id, 'Meister'
    from public.firmen_tarifvertraege where firma_id=current_setting('test.firma')::uuid and name='Zeitarbeit GVP/DGB' and vorgegeben;
  raise exception 'FEHLER: fremde Entgeltgruppe akzeptiert';
exception when raise_exception then
  if sqlerrm like 'FEHLER%' then raise; end if;
  raise notice 'ok: Entgeltgruppe muss zum gewählten Vertrag gehören';
end $$;
do $$ begin
  insert into public.personal (firma_id, bereich_id, vorname) values (current_setting('test.firma')::uuid, (select id from public.bereiche where name = 'Hamburg'), 'Heimlich');
  raise exception 'FEHLER: Personal in fremdem Standort eingetragen';
exception when insufficient_privilege then raise notice 'ok: kein Personal in fremden Standorten'; end $$;
insert into public.einsaetze (firma_id, vorgang_id, personal_id)
  select :'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), (select id from public.personal where vorname = 'Eva');
select pruefe((select count(*) = 1 from public.einsaetze), 'Bearbeiter plant Eva für Messe-Catering ein');
insert into public.einsatzplaene (vorgang_id, firma_id, ort) select id, :'firma', 'Messe Berlin, Halle 3' from public.vorgaenge where titel = 'Messe-Catering ITB';
select pruefe((select ort = 'Messe Berlin, Halle 3' from public.einsatzplaene), 'Bearbeiter legt Einsatzplan an');
do $$ begin
  insert into public.einsaetze (firma_id, vorgang_id, personal_id)
    select current_setting('test.firma')::uuid, (select id from public.vorgaenge where titel = 'Hotel Hamburg'), (select id from public.personal where vorname = 'Eva');
  raise exception 'FEHLER: Einsatz für unsichtbare Ausschreibung';
exception when insufficient_privilege or not_null_violation then raise notice 'ok: kein Einsatz für fremde Ausschreibungen'; end $$;

-- Outsider sees nothing.
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) from public.vorgaenge) = 0 and (select count(*) from public.firmen) = 0, 'Fremde sehen nichts');
select pruefe((select count(*) = 0 from public.personal), 'Fremde sehen kein Personal');
select pruefe((select count(*) = 0 from public.einsaetze), 'Fremde sehen keine Einsätze');
select pruefe((select count(*) = 0 from public.einsatzplaene), 'Fremde sehen keine Einsatzpläne');
do $$ begin
  perform public.einladung_annehmen('geheim');
  raise exception 'FEHLER: Einladung zweimal nutzbar';
exception when raise_exception then
  if sqlerrm like 'FEHLER%' then raise; end if;
  raise notice 'ok: Einladung nur einmal und nur für die eingeladene Adresse';
end $$;

-- Owner: seats, admin promotion, cannot remove the last owner.
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe(public.nutzer_zaehlen(:'firma') = 2, 'Inhaber + Bearbeiter = 2 Nutzer');
update public.mitglieder set rolle = 'leser' where user_id = '00000000-0000-0000-0000-00000000000b';
select pruefe(public.nutzer_zaehlen(:'firma') = 1, 'Leser sind kostenlos');
select pruefe((select count(*) from public.vorgaenge) = 3, 'Inhaber sieht alles');
do $$ begin
  update public.mitglieder set rolle = 'admin' where user_id = '00000000-0000-0000-0000-00000000000a';
  raise exception 'FEHLER: letzter Inhaber entfernt';
exception when raise_exception then
  if sqlerrm like 'FEHLER%' then raise; end if;
  raise notice 'ok: letzter Inhaber bleibt';
end $$;
select pruefe((select count(*) from public.protokoll) = 2, 'Protokoll hat 2 Einträge');

-- Setup assistant: the owner saves one firm-wide search profile, the reader cannot change it.
insert into public.suchprofile (firma_id, name, beschreibung, einstellungen)
  values (:'firma', 'Perlease GmbH', 'Zeitarbeit', '{"leistungen": [{"name": "Service", "cpv": ["79620"], "woerter": ["servicepersonal"]}]}');
do $$ begin
  insert into public.suchprofile (firma_id, name) select firma_id, 'zweites' from public.suchprofile limit 1;
  raise exception 'FEHLER: zweites Firmen-Suchprofil angelegt';
exception when unique_violation then raise notice 'ok: ein Suchprofil pro Firma'; end $$;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) from public.suchprofile) = 1, 'Mitarbeiter sieht das Suchprofil');
update public.suchprofile set beschreibung = 'gehackt';
select pruefe((select beschreibung from public.suchprofile) = 'Zeitarbeit', 'Leser ändert das Suchprofil nicht');

-- Daily mail: everyone sets only their own hour.
insert into public.benachrichtigungen (firma_id, user_id, stunde) values (:'firma', '00000000-0000-0000-0000-00000000000b', 7);
do $$ begin
  insert into public.benachrichtigungen (firma_id, user_id, stunde) select firma_id, '00000000-0000-0000-0000-00000000000a', 9 from public.mitglieder limit 1;
  raise exception 'FEHLER: Mail-Zeit für jemand anderen gesetzt';
exception when insufficient_privilege then raise notice 'ok: nur die eigene Mail-Zeit'; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
do $$ begin
  insert into public.benachrichtigungen (firma_id, user_id, stunde) values (current_setting('test.firma')::uuid, auth.uid(), 7);
  raise exception 'FEHLER: Fremder bekommt Mails einer Firma';
exception when insufficient_privilege or foreign_key_violation then raise notice 'ok: Fremde bekommen keine Mails'; end $$;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*) from public.benachrichtigungen) = 0, 'Inhaber sieht fremde Mail-Zeiten nicht');

-- Phone notifications: own devices and messages only, server keys hidden.
reset role;
insert into public.app_schluessel values ('vapid_public', 'OEFFENTLICH'), ('vapid_private', 'GEHEIM');
insert into public.push_nachrichten (user_id, titel) values ('00000000-0000-0000-0000-00000000000b', 'Für Berlin');
set role authenticated;
select pruefe(public.push_schluessel() = 'OEFFENTLICH', 'Öffentlicher Push-Schlüssel lesbar');
select pruefe(not exists (select 1 from public.app_schluessel), 'Server-Schlüssel nicht lesbar');
insert into public.push_abos (endpoint, p256dh, auth) values ('https://push.example/a', 'k', 'a');
select pruefe((select user_id from public.push_abos) = auth.uid(), 'Gerät gehört dem Anmelder');
select pruefe(not exists (select 1 from public.push_nachrichten), 'Fremde Push-Texte nicht lesbar');
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(not exists (select 1 from public.push_abos), 'Fremde Geräte nicht lesbar');
select pruefe((select count(*) from public.push_nachrichten) = 1, 'Eigene Push-Texte lesbar');
-- Selected snapshots never grant access to the original brief or financial rows.
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.kalkulationsvorlagen(firma_id,eingaben) values (:'firma','{"gewinn":30}');
select id as vorgang from public.vorgaenge where titel='Messe-Catering ITB' \gset
insert into public.vorgang_freigaben(firma_id,vorgang_id,empfaenger_id,titel,inhalte) values
  (:'firma',:'vorgang','00000000-0000-0000-0000-00000000000b','Einsatz ITB','{"leistungen":"Service am Messestand"}');
select public.mitglied_aktualisieren(:'firma','00000000-0000-0000-0000-00000000000b','Berlin Service','Serviceleiter/in','mitarbeiter',false,false,array[:'berlin']::uuid[]);
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select funktion from public.mitglieder where user_id=auth.uid())='Serviceleiter/in','Funktion unabhängig von Zugriff gespeichert');
select pruefe(not exists(select 1 from public.vorgaenge),'Eingeschränkte Mitarbeiter sehen keine Original-Steckbriefe');
select pruefe(not exists(select 1 from public.kalkulationsvorlagen),'Eingeschränkte Mitarbeiter sehen keine Finanzwerte');
select pruefe((select count(*) from public.vorgang_freigaben)=1,'Empfänger sieht nur ausgewählte Freigabe');
select pruefe((select inhalte from public.vorgang_freigaben)='{"leistungen":"Service am Messestand"}'::jsonb,'Freigabe enthält nur ausgewählte Texte');
update public.mitglieder set finanzen=true where user_id=auth.uid();
select pruefe(not (select finanzen from public.mitglieder where user_id=auth.uid()),'Mitarbeiter kann sich Finanzrechte nicht selbst geben');
do $$ begin
  perform public.mitglied_aktualisieren(current_setting('test.firma')::uuid,auth.uid(),'Ich','Chef','admin',true,true,'{}');
  raise exception 'FEHLER: Mitarbeiter durfte sich selbst hochstufen';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe(not exists(select 1 from public.vorgang_freigaben),'Fremde sehen auch mit Freigabe-ID nichts');
select test_als('00000000-0000-0000-0000-00000000000a');
select public.mitglied_aktualisieren(:'firma','00000000-0000-0000-0000-00000000000b','Berlin Service','Serviceleiter/in','bearbeiter',false,false,array[:'berlin']::uuid[]);
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(exists(select 1 from public.vorgaenge),'Vollständige Steckbriefe nach ausdrücklicher Rechteänderung sichtbar');
select pruefe(not exists(select 1 from public.kalkulationsvorlagen),'Bearbeiter ohne Finanzfreigabe sieht keine Kalkulation');
select test_als('00000000-0000-0000-0000-00000000000a');
select public.mitglied_aktualisieren(:'firma','00000000-0000-0000-0000-00000000000b','Berlin Service','Serviceleiter/in','bearbeiter',true,false,array[:'berlin']::uuid[]);
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(exists(select 1 from public.kalkulationsvorlagen),'Ausdrückliche Finanzfreigabe greift');
-- Standortleitung ist auf exakt einen zugewiesenen Bereich beschränkt und erhält keine Finanzrechte.
select test_als('00000000-0000-0000-0000-00000000000a');
select public.mitglied_aktualisieren(:'firma','00000000-0000-0000-0000-00000000000b','Berlin Leitung','Standortleitung','standortleitung',true,false,array[:'berlin']::uuid[]);
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(public.darf_bearbeiten(:'firma',:'berlin') and not public.darf_bearbeiten(:'firma',:'hamburg'),'Standortleitung bearbeitet nur zugeordneten Bereich');
select pruefe(not public.darf_bereich(:'firma',null) and not public.darf_bearbeiten(:'firma',null),'Standortleitung sieht und ändert keine firmenweiten Vorgänge');
select pruefe(not jarvis_intern.darf_finanzen(:'firma',:'berlin'),'Standortleitung erhält trotz Anfrage keine Finanzrechte');
insert into public.personal(firma_id,bereich_id,vorname) values (:'firma',:'berlin','Leitungskraft');
insert into public.firmen_qualifikationen(firma_id,bereich_id,name,erstellt_von) values (:'firma',:'berlin','Brandschutzhelfer',auth.uid());
select pruefe((select count(*)=1 from public.firmen_qualifikationen where name='Brandschutzhelfer'),'Standortleitung ergänzt Qualifikationen');
do $$ begin
  insert into public.personal(firma_id,bereich_id,vorname) values (current_setting('test.firma')::uuid,(select id from public.bereiche where name='Hamburg'),'Fremder Standort');
  raise exception 'FEHLER: Standortleitung bearbeitete fremden Bereich';
exception when insufficient_privilege then raise notice 'ok: Standortleitung bleibt standortbegrenzt'; end $$;
do $$ begin
  insert into public.firmen_qualifikationen(firma_id,name,erstellt_von) values (current_setting('test.firma')::uuid,'Globale Quali',auth.uid());
  raise exception 'FEHLER: Standortleitung legte globale Qualifikation an';
exception when insufficient_privilege then raise notice 'ok: globale Qualifikationen bleiben Administration'; end $$;
select test_als('00000000-0000-0000-0000-00000000000a');
select public.mitglied_aktualisieren(:'firma','00000000-0000-0000-0000-00000000000b','Berlin Service','Serviceleiter/in','bearbeiter',true,false,array[:'berlin']::uuid[]);
select test_als('00000000-0000-0000-0000-00000000000a');
delete from public.vorgang_freigaben;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(not exists(select 1 from public.vorgang_freigaben),'Widerruf wirkt sofort');

-- Every offer version waits for a manager; employees cannot approve it themselves.
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.angebotsmappen(firma_id,vorgang_id,text) values (:'firma',:'vorgang','Angebot 100 Euro') returning id as mappe \gset
select set_config('test.mappe', :'mappe', false);
select pruefe((select freigabe_status='wartet' from public.angebotsmappen where id=:'mappe'),'Angebot wartet auf Chef-Freigabe');
select test_als('00000000-0000-0000-0000-00000000000b');
do $$ begin
  update public.angebotsmappen set freigabe_status='genehmigt',freigabe_von=auth.uid(),freigabe_am=now() where id=current_setting('test.mappe')::uuid;
  raise exception 'FEHLER: Bearbeiter genehmigte eigenes Angebot';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; raise notice 'ok: nur Firmenleitung genehmigt'; end $$;
select test_als('00000000-0000-0000-0000-00000000000a');
update public.angebotsmappen set freigabe_status='genehmigt',freigabe_von=auth.uid(),freigabe_am=now() where id=:'mappe';
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.angebotsabgaben(firma_id,mappe_id,portal,dateiname,mime,groesse)
values (:'firma',:'mappe','Testportal','eingang.pdf','application/pdf',10);
select pruefe((select count(*)=1 from public.angebotsabgaben),'Freigegebenes Angebot samt Eingangsbeleg protokolliert');

-- Deleting the person who logged the proof keeps the proof but clears the author reference.
reset role;
insert into auth.users values ('00000000-0000-0000-0000-0000000000e1', 'test-loeschen@firma.test', '{}');
update public.angebotsabgaben set abgegeben_von='00000000-0000-0000-0000-0000000000e1' where dateiname='eingang.pdf';
delete from auth.users where id='00000000-0000-0000-0000-0000000000e1';
select pruefe((select abgegeben_von is null and dateiname='eingang.pdf' from public.angebotsabgaben where dateiname='eingang.pdf'), 'Angebotsbeleg bleibt bei Kontolöschung erhalten');

-- Registration: with a confirmed e-mail the firm is created at once, free plan, with the address.
insert into auth.users values
  ('00000000-0000-0000-0000-0000000000d1', 'neu@firma.test', '{"vorname":"Eva","nachname":"Neu","firma":"Neu GmbH","strasse":"Weg 1","plz":"52531","ort":"Übach","website":"https://www.neu-firma.example"}');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000d1');
select public.registrierung_abschliessen() as neufirma \gset
select pruefe((select plz='52531' and name='Neu GmbH' and paket='kostenlos' and website='https://www.neu-firma.example' from public.firmen where id=:'neufirma'), 'Firma kostenlos mit Anschrift und Website angelegt');
select pruefe((select rolle='inhaber' and anzeigename='Eva Neu' from public.mitglieder where firma_id=:'neufirma'), 'Registrierte Person ist Inhaber');
select pruefe(public.registrierung_abschliessen() is null, 'Kein zweites Anlegen');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe(public.registrierung_abschliessen() is null, 'Ohne Registrierungsdaten keine Firma');
-- Shared public facts must never grant access to another firm's operational records.
reset role;
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist)
values('bks:test','bks','test','v1','2026-10-30','Elektriker für die Verwaltung','https://example.test/notice','Stadt Test','buyer-1','offen','2100-01-01');
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist)
values('bks:alt','bks','alt','v1','2026-10-30','Geschlossene Ausschreibung','https://example.test/old','Stadt Test','buyer-1','offen','2000-01-01');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*)=1 from public.katalog_suche(:'firma','','','','offen')),'Bestandssuche schließt abgelaufene Fristen aus');
select pruefe((select count(*)=0 from public.katalog_suche(:'selbst','','','','offen')),'Katalogsuche verlangt Mitgliedschaft der angegebenen Firma');
reset role;
-- Rohdaten verkleinern: Fristen, Werte, Laufzeiten, Lose und Zuschläge bleiben, Beschreibung, Positionen und Dokumente fallen weg.
select pruefe((select r ? '_schlank' and r #>> '{tender,tenderPeriod,endDate}' = '2026-12-01' and r #>> '{tender,lots,0,contractPeriod,endDate}' = '2028-01-31'
   and r #>> '{tender,value,amount}' = '1000' and r #>> '{awards,0,suppliers,0,name}' = 'Firma X' and r #>> '{buyer,contactPoint,email}' = 'vergabe@stadt.test'
   and not (r -> 'tender') ? 'description' and not (r -> 'tender') ? 'items' and not (r -> 'tender') ? 'documents' and not r ? 'parties'
   and length(r::text) < length(o::text)
  from (select o, jarvis_intern.roh_schlank(o) r from (select '{"ocid":"ocds-1","id":"n1","date":"2026-11-01","parties":[{"id":"x","name":"Max"}],
   "buyer":{"name":"Stadt","contactPoint":{"email":"vergabe@stadt.test"}},
   "tender":{"title":"T","description":"lang lang lang","value":{"amount":1000,"currency":"EUR"},"tenderPeriod":{"endDate":"2026-12-01"},
   "items":[{"id":"1","classification":{"id":"90911000"}}],"documents":[{"url":"https://x"}],
   "lots":[{"id":"LOT-1","title":"Los","description":"d","contractPeriod":{"endDate":"2028-01-31"}}]},
   "awards":[{"id":"a","suppliers":[{"name":"Firma X","address":{"street":"s"}}]}]}'::jsonb o) x) y), 'Rohdaten schlank: Nötiges bleibt, Ballast fällt weg');
-- Öffentliche Demo: anonyme Suche in den öffentlichen Bekanntmachungen, nie Kundendaten.
reset role;
insert into jarvis_intern.demo_steckbriefe (katalog_id, titel, markdown) values ('bks:test', 'Elektriker für die Verwaltung', repeat('Neutraler Steckbrief. ', 20));
set role anon;
select pruefe((select count(*) = 1 from public.demo_suche('', '', 'offen')), 'Demo: ohne Anmeldung die offenen Bekanntmachungen');
select pruefe((select count(*) = 2 from public.demo_suche('', '', 'alle')), 'Demo: auf Wunsch auch abgelaufene');
select pruefe((select count(*) = 1 and bool_and(steckbrief) from public.demo_suche('Elektriker', '', 'offen')), 'Demo: Stichwortsuche mit Kennzeichen Beispiel-Steckbrief');
select pruefe((select count(*) = 0 from public.demo_suche('Elektriker', 'Hamburg', 'offen')), 'Demo: Ortsfilter');
-- Ortssuche (24.11.2026): eine Zahl ist nur ein Postleitzahl-Anfang, ein Ortsname sucht im Ortstext.
reset role;
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,ort,plz) values
  ('bks:ort1','bks','ort1','v1','2026-11-20','Reinigung Kreishaus','https://example.test/1','Kreis Düren','buyer-o1','offen','2100-01-01','52349 Düren DEA26','{52349}'),
  ('bks:ort2','bks','ort2','v1','2026-11-20','Reinigung Forstamt','https://example.test/2','Forstamt Mirow','buyer-o2','offen','2100-01-01','17252 Mirow, Rudolf-Breitscheid-Str.26','{17252}'),
  ('bks:ort3','bks','ort3','v1','2026-11-20','Reinigung Dortmunder U','https://example.test/3','Stadt Dortmund','buyer-o3','offen','2100-01-01','Dortmund DEA52','{}');
set role anon;
select pruefe((select count(*) = 1 and bool_and(id = 'bks:ort1') from public.demo_suche('', '52', 'offen')), 'Demo: „52“ findet nur Postleitzahlen, die mit 52 beginnen (nicht 17252, nicht DEA52)');
select pruefe((select count(*) = 1 and bool_and(id = 'bks:ort1') from public.demo_suche('', 'düren', 'offen')), 'Demo: Ortsname ohne Rücksicht auf Groß- und Kleinschreibung');
select pruefe((select count(*) = 1 and bool_and(id = 'bks:ort2') from public.demo_suche('Reinigung', '17252', 'offen')), 'Demo: ganze Postleitzahl mit Stichwort');
select pruefe((select count(*) = 0 from public.demo_suche('', '99', 'alle')), 'Demo: Postleitzahl ohne Treffer');
select pruefe((select count(*) = 4 from public.demo_suche('', '%_', 'offen')), 'Demo: Platzhalterzeichen im Ort wirken wie kein Ort');
reset role;
select pruefe((select count(*) = 1 from jarvis_intern.such_abo_treffer('Reinigung', '52', '2026-11-01')), 'Abo: dieselbe Ortssuche (nur Postleitzahl-Anfang)');
select pruefe(jarvis_intern.plz_anfaenge('{52349,5020,00-950,abc}') @> '{52,523,5234,52349,50,502,5020}' and not jarvis_intern.plz_anfaenge('{52349,5020,00-950,abc}') && '{00,ab,5,523490}', 'Postleitzahl-Anfänge: 2 bis 5 Stellen, nur reine Ziffern');
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,ort,plz) values
  ('bks:ort4','bks','ort4','v1','2026-11-20','Transporte','https://example.test/4','EWN','buyer-o4','offen','2100-01-01','16831 EWN Rheinsberg','{16831}'),
  ('bks:ort5','bks','ort5','v1','2026-11-20','Kanal','https://example.test/5','Stadt Übach-Palenberg','buyer-o5','offen','2100-01-01','52531 Übach-Palenberg DEA','{52531}');
select pruefe((select count(*) = 0 from jarvis_intern.katalog_suche_ids('', 'heinsberg', true, null, 30)), 'Ortsname beginnt ein Wort: „Heinsberg“ findet nicht „Rheinsberg“');
select pruefe((select count(*) = 1 from jarvis_intern.katalog_suche_ids('', 'Rheinsberg', true, null, 30)) and (select count(*) = 1 from jarvis_intern.katalog_suche_ids('', 'palenberg', true, null, 30)) and (select count(*) = 1 from jarvis_intern.katalog_suche_ids('', 'Übach-Palenberg', true, null, 30)), 'Ortsname: ganzer Name, Teil nach Bindestrich, Name mit Bindestrich');
delete from public.vergabekatalog where id in ('bks:ort4', 'bks:ort5');
delete from public.vergabekatalog where id in ('bks:ort1', 'bks:ort2', 'bks:ort3');
set role anon;
select pruefe((select public.demo_eintrag('bks:test')->>'steckbrief' like 'Neutraler%' and public.demo_eintrag('bks:test')->>'titel' = 'Elektriker für die Verwaltung'), 'Demo: Eintrag mit Beispiel-Steckbrief');
select pruefe(public.demo_eintrag('gibt-es-nicht') is null, 'Demo: unbekannter Eintrag');
select pruefe((select count(*) = 1 from public.demo_steckbriefe()) and public.demo_steckbrief('bks:test') is not null, 'Demo: Liste der Beispiel-Steckbriefe');
do $$ begin
  perform 1 from public.vergabekatalog;
  raise exception 'FEHLER: anon liest den Katalog direkt';
exception when insufficient_privilege then null; end $$;
do $$ begin
  perform 1 from jarvis_intern.social_posts;
  raise exception 'FEHLER: anon liest die Social-Posts';
exception when insufficient_privilege then null; end $$;
do $$ begin
  perform 1 from jarvis_intern.demo_steckbriefe;
  raise exception 'FEHLER: anon liest die Steckbrief-Tabelle direkt';
exception when insufficient_privilege then null; end $$;
do $$ begin
  perform 1 from jarvis_intern.quellen_stand;
  raise exception 'FEHLER: anon liest den Merkpunkt der Quellen';
exception when insufficient_privilege then null; end $$;
do $$ begin
  perform 1 from jarvis_katalog.bewertungen;
  raise exception 'FEHLER: anon liest Bewertungen';
exception when insufficient_privilege then null; end $$;
reset role;
-- Social posts: Facebook/Instagram share the channel 'meta'; one post per day, channel and slot; unknown channels refused.
insert into jarvis_intern.social_posts (tag, kanal, slot, art, text) values ('2026-11-27', 'meta', 3, 'zahl', 'Test');
do $$ begin
  insert into jarvis_intern.social_posts (tag, kanal, slot, art, text) values ('2026-11-27', 'meta', 3, 'tipp', 'Test');
  raise exception 'FEHLER: zweiter Facebook/Instagram-Post am selben Tag';
exception when unique_violation then null; end $$;
do $$ begin
  insert into jarvis_intern.social_posts (tag, kanal, slot, art, text) values ('2026-11-27', 'tiktok', 1, 'tipp', 'Test');
  raise exception 'FEHLER: unbekannter Kanal angenommen';
exception when check_violation then null; end $$;
delete from jarvis_intern.social_posts where tag = '2026-11-27' and kanal = 'meta';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select public.katalog_uebernehmen(:'firma','bks:test',null) as katalog_vorgang \gset
select pruefe((select katalog_id='bks:test' from public.vorgaenge where id=:'katalog_vorgang'),'Katalogtreffer wird ohne doppelte Ausschreibung übernommen');
select pruefe(public.katalog_uebernehmen(:'firma','bks:test',null)=:'katalog_vorgang','Wiederholte Übernahme bleibt idempotent');
insert into public.treffer_feedback(firma_id,vorgang_id,grund) values(:'firma',:'katalog_vorgang','region');
insert into public.partnerprofile(firma_id,name,leistungen) values(:'firma','Testpartner','Elektroarbeiten');
select test_als('00000000-0000-0000-0000-0000000000d1');
select pruefe(not exists(select 1 from public.treffer_feedback),'Andere Firma sieht keine Rückmeldungen');
select pruefe(not exists(select 1 from public.partnerprofile),'Partnerprofile sind ohne Opt-in unsichtbar');
select test_als('00000000-0000-0000-0000-00000000000a');
update public.partnerprofile set sichtbar=true where firma_id=:'firma';
select test_als('00000000-0000-0000-0000-0000000000d1');
select pruefe((select count(*)=1 from public.partnerprofile),'Nur freigegebenes Partnerprofil sichtbar');
reset role;
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||'{"version":"v2","quell_datum":"2026-10-31T10:00:00Z","frist":"2101-01-01T00:00:00Z"}'::jsonb)) from public.vergabekatalog k where id='bks:test';
select pruefe((select version='v2' and frist='2101-01-01' from public.vergabekatalog where id='bks:test'),'Änderungen aktualisieren zentralen Bestand');
select pruefe((select count(*)=1 from public.katalog_aenderungen where katalog_id='bks:test'),'Änderungsverlauf wird gespeichert');
select pruefe((select frist='2101-01-01' from public.vorgaenge where id=:'katalog_vorgang'),'Geänderte Frist wird im eigenen Vorgang nachgeführt');
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||'{"version":"v0","quell_datum":"2025-01-01T10:00:00Z","frist":"2000-01-01T00:00:00Z"}'::jsonb)) from public.vergabekatalog k where id='bks:test';
select pruefe((select version='v2' from public.vergabekatalog where id='bks:test'),'Ältere Exporte überschreiben neue Fristen nicht');
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||'{"quell_datum":"2026-11-01T10:00:00Z"}'::jsonb)) from public.vergabekatalog k where id='bks:test';
select pruefe((select count(*)=1 from public.katalog_aenderungen where katalog_id='bks:test'),'Gleicher Inhalt erzeugt keine neue kostenpflichtige Version');
-- Unchanged notices are not written again (20261203010000): the row keeps its transaction id.
select xmin::text as vorher from public.vergabekatalog where id='bks:test' \gset
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k))) from public.vergabekatalog k where id='bks:test';
select pruefe((select xmin::text=:'vorher' from public.vergabekatalog where id='bks:test'),'Unveränderte Bekanntmachung wird nicht neu geschrieben');
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||jsonb_build_object('roh',k.roh||'{"id":"neu-1"}'::jsonb))) from public.vergabekatalog k where id='bks:test';
select pruefe((select xmin::text<>:'vorher' and roh->>'id'='neu-1' from public.vergabekatalog where id='bks:test'),'Geänderte Rohdaten bei gleicher Version werden übernommen');
update public.vergabekatalog set roh=roh||'{"_schlank":true}'::jsonb where id='bks:test';
select xmin::text as vorher from public.vergabekatalog where id='bks:test' \gset
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||jsonb_build_object('roh',(k.roh-'_schlank')||'{"viel":"Text"}'::jsonb))) from public.vergabekatalog k where id='bks:test';
select pruefe((select xmin::text=:'vorher' and roh->>'_schlank'='true' and not roh ? 'viel' from public.vergabekatalog where id='bks:test'),'Verkleinerte Rohdaten bleiben verkleinert');
select jarvis_katalog.aufnehmen(jsonb_build_array(to_jsonb(k)||jsonb_build_object('quell_datum','2026-11-02T10:00:00Z','roh',(k.roh-'_schlank')||'{"id":"neu-2","viel":"Text"}'::jsonb))) from public.vergabekatalog k where id='bks:test';
select pruefe((select quell_datum='2026-11-02T10:00:00Z' and roh->>'_schlank'='true' and roh->>'id'='neu-2' and not roh ? 'viel' from public.vergabekatalog where id='bks:test'),'Neueres Datum: verkleinerte Rohdaten behalten, Kennung nachgeführt');
update public.vergabekatalog set roh=roh-'_schlank' where id='bks:test';
select pruefe(jarvis_katalog.ki_tageslimit('2026-11-15T12:00:00Z')=11,'Tageslimit 11 USD (rund 10 Euro)');
select pruefe(jarvis_katalog.ki_reservieren(3.1,'test') is null,'Einzelanfragen bleiben auf höchstens 3 USD begrenzt');
select jarvis_katalog.ki_reservieren(3,'test') as reservierung \gset
select pruefe(jarvis_katalog.ki_reservieren(3,'test') is not null and jarvis_katalog.ki_reservieren(3,'test') is not null,'Bis zum Tageslimit sind mehrere Anfragen möglich');
select pruefe(jarvis_katalog.ki_reservieren(3,'test') is null,'KI-Tageslimit wird vor Anfrage atomar geprüft');
select jarvis_katalog.ki_abschliessen(:'reservierung',0.1);
select jarvis_katalog.ki_abschliessen(:'reservierung',0.01);
select pruefe((select reserviert=0.1 from jarvis_katalog.ki_kosten where id=:'reservierung'),'Abrechnung gibt Reservierung nur einmal frei');
-- A reservation left open for more than an hour is settled at an estimate (at most 0.50 USD) on the next reservation.
insert into jarvis_katalog.ki_kosten(zeit,zweck,reserviert) values (now()-interval '2 hours','web',2.05) returning id as offen \gset
select jarvis_katalog.ki_reservieren(0.01,'test');
select pruefe((select verbraucht=0.5 and reserviert=0.5 from jarvis_katalog.ki_kosten where id=:'offen'),'Hängende Reservierung wird nach einer Stunde mit höchstens 0,50 USD abgerechnet');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*)=0 from public.vergabekatalog),'Nichtmitglieder sehen keinen Katalog');
do $$ begin
 perform jarvis_katalog.ki_reservieren(0.1,'heimlich');
 raise exception 'FEHLER: Nutzer durfte Budget direkt verändern';
exception when insufficient_privilege then raise notice 'ok: Budgetledger ist intern'; end $$;
select test_als('00000000-0000-0000-0000-00000000000a');
update public.mitglieder set aktiv=false where firma_id=:'firma' and user_id='00000000-0000-0000-0000-00000000000b';
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe(public.meine_rolle(:'firma') is null,'Gesperrter Mitarbeiter verliert nur den Firmenzugang');
select pruefe(not exists(select 1 from public.vorgaenge where firma_id=:'firma'),'Gesperrter Mitarbeiter verliert RLS-Zugriff');
select test_als('00000000-0000-0000-0000-00000000000a');
update public.mitglieder set aktiv=true where firma_id=:'firma' and user_id='00000000-0000-0000-0000-00000000000b';
select set_config('test.firma', :'firma', false);
do $$ begin
 update public.mitglieder set aktiv=false where firma_id=current_setting('test.firma')::uuid and user_id=auth.uid();
 raise exception 'FEHLER: Letzter Inhaber wurde gesperrt';
exception when raise_exception then
 if sqlerrm = 'FEHLER: Letzter Inhaber wurde gesperrt' then raise; end if;
 raise notice 'ok: Letzter aktiver Inhaber bleibt geschützt';
end $$;
update public.vorgaenge set kaufverantwortlich_id='00000000-0000-0000-0000-00000000000b' where titel='Messe-Catering ITB';
select pruefe((select kaufverantwortlich_id='00000000-0000-0000-0000-00000000000b' from public.vorgaenge where titel='Messe-Catering ITB'),'Kaufmännische Zuständigkeit wird für passenden Bereich gespeichert');
do $$ begin
 update public.vorgaenge set kaufverantwortlich_id='00000000-0000-0000-0000-00000000000b' where titel='Hotel Hamburg';
 raise exception 'FEHLER: Bearbeiter ohne Bereichszugriff wurde zugewiesen';
exception when raise_exception then
 if sqlerrm = 'FEHLER: Bearbeiter ohne Bereichszugriff wurde zugewiesen' then raise; end if;
 raise notice 'ok: kaufmännische Zuweisung prüft den Bereichszugriff';
end $$;
update public.mitglieder set aktiv=false where firma_id=:'firma' and user_id='00000000-0000-0000-0000-00000000000b';
do $$ begin
 update public.vorgaenge set kaufverantwortlich_id='00000000-0000-0000-0000-00000000000b' where titel='Bundesweit';
 raise exception 'FEHLER: Gesperrter Mitarbeiter wurde zugewiesen';
exception when raise_exception then
 if sqlerrm = 'FEHLER: Gesperrter Mitarbeiter wurde zugewiesen' then raise; end if;
 raise notice 'ok: kaufmännische Zuweisung verlangt ein aktives Mitglied';
end $$;
-- Team notes: visible to people who see the tender, invisible to other firms.
reset role;
select id as notiz_vorgang from public.vorgaenge where firma_id=:'firma' limit 1 \gset
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.vorgang_notizen (firma_id, vorgang_id, text) values (:'firma', :'notiz_vorgang', 'Kunde angerufen');
select pruefe((select count(*)=1 from public.vorgang_notizen where vorgang_id=:'notiz_vorgang'), 'Notiz zur Ausschreibung gespeichert');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*)=0 from public.vorgang_notizen), 'Fremde Firma sieht keine Notizen');
do $$ begin
  insert into public.vorgang_notizen (firma_id, vorgang_id, text) select firma_id, id, 'fremd' from public.vorgaenge limit 1;
  if found then raise exception 'FEHLER: Fremde Notiz angelegt'; end if;
exception when insufficient_privilege or check_violation then null; end $$;
reset role;

-- Own deadlines and the calendar feed: the token shows its owner's visible deadlines, nothing for wrong tokens.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.eigene_termine (firma_id, titel, zeit) values (:'firma', 'Ortsbesichtigung', now() + interval '3 days');
insert into public.kalender_abos (token, firma_id) values (repeat('a', 43), :'firma');
select pruefe((select count(*)=1 from public.eigene_termine), 'Eigener Termin gespeichert');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*)=0 from public.eigene_termine), 'Fremde sehen keine eigenen Termine');
reset role;
select set_config('test.uid', '', false);
set role anon;
select pruefe((select count(*)>=1 from public.kalender_fristen(repeat('a', 43)) where art='eigen'), 'Kalender-Abo liefert eigene Termine');
select pruefe((select count(*)=0 from public.kalender_fristen(repeat('b', 43))), 'Falscher Kalender-Schlüssel liefert nichts');
reset role;

-- References: the administration keeps them, other firms see nothing.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.referenzen (firma_id, auftraggeber, leistung, von, bis) values (:'firma', 'Stadt Aachen', 'Reinigung Rathaus', '2024-01-01', '2025-12-31');
select pruefe((select count(*)=1 from public.referenzen), 'Referenz gespeichert');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*)=0 from public.referenzen), 'Fremde Firma sieht keine Referenzen');
do $$ begin
  insert into public.referenzen (firma_id, auftraggeber, leistung) values (current_setting('test.firma')::uuid, 'x', 'y');
  raise exception 'FEHLER: Fremde Referenz angelegt';
exception when insufficient_privilege or check_violation then null; end $$;
reset role;

-- Calculation templates: kept per firm, invisible to others; award comparison runs for members only.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.kalkulationsprofile (firma_id, name, eingaben) values (:'firma', 'Gastro', '{"lohn": 15}');
select pruefe((select count(*)=1 from public.kalkulationsprofile), 'Kalkulationsvorlage gespeichert');
reset role;
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,beschreibung,link,auftraggeber,auftraggeber_id,cpv,status,zuschlaege) values
('test:z1','bks','z1','1',now(),'Leihpersonal Gastronomie','Servicekräfte','https://example.org/1','Stadt A','a',array['79620000'],'vergeben','[{"id":"1","datum":"2025-05-01T00:00:00.000Z","gewinner":["Muster GmbH"],"wert":420000,"waehrung":"EUR"}]'),
('test:z2','bks','z2','1',now(),'Unterhaltsreinigung Rathaus','Reinigung','https://example.org/2','Stadt B','b',array['90910000'],'vergeben','[{"id":"2","datum":"kaputt","gewinner":[],"wert":90000,"waehrung":"EUR"},{"id":"3","datum":null,"gewinner":[],"wert":5,"waehrung":"EUR"}]');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select array_agg(id)=array['test:z1'] from public.zuschlag_vergleich(:'firma', '{}', array['79620000'])), 'Zuschlagsvergleich findet nur die gleiche CPV-Gruppe');
select pruefe((select array_agg(id)=array['test:z2'] from public.zuschlag_vergleich(:'firma', array['rathaus'], '{}')), 'Zuschlagsvergleich findet per Stichwort, kaputtes Datum und Kleinstwert stören nicht');
select pruefe((select count(*)=0 from public.zuschlag_vergleich(:'firma', '{}', array['79620000'], 'test:z1')), 'Eigene Bekanntmachung wird nicht mit sich selbst verglichen');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*)=0 from public.kalkulationsprofile), 'Fremde Firma sieht keine Kalkulationsvorlagen');
select pruefe((select count(*)=0 from public.zuschlag_vergleich(:'firma', array['Reinigung'], array['90910000'])), 'Fremde bekommen keinen Zuschlagsvergleich dieser Firma');
reset role;

-- Team: absences follow the worker's location rights, contacts per location, change log only for owners.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.personal (firma_id, bereich_id, vorname, nachname) values (:'firma', :'berlin', 'Protokoll', 'Berlin') returning id as p_berlin \gset
insert into public.personal (firma_id, bereich_id, vorname, nachname) values (:'firma', :'hamburg', 'Protokoll', 'Hamburg') returning id as p_hamburg \gset
update public.personal set status = 'einsatz' where id = :'p_berlin';
update public.bereiche set ansprechpartner = 'Frau Berg', telefon = '030 123' where id = :'berlin';
select pruefe((select count(*) >= 1 from public.aenderungsprotokoll where bereich = 'personal' and aktion = 'UPDATE' and datensatz = 'Protokoll Berlin'
  and aenderungen @> '[{"feld": "status", "alt": "verfuegbar", "neu": "einsatz"}]'), 'Protokoll hält Statusänderung mit alt und neu fest');
select pruefe((select count(*) = 1 from public.aenderungsprotokoll where bereich = 'bereiche' and aktion = 'UPDATE' and wer <> ''), 'Protokoll nennt, wer den Standort geändert hat');
update public.personal set notiz = 'Streng vertraulich' where id = :'p_berlin';
select pruefe((select count(*) = 0 from public.aenderungsprotokoll where aenderungen::text like '%Streng vertraulich%')
  and (select count(*) = 1 from public.aenderungsprotokoll where aenderungen @> '[{"feld": "notiz", "neu": "geändert"}]'), 'D10: Protokoll speichert keine Notiztexte');
do $$ begin
  insert into public.aenderungsprotokoll (firma_id, bereich, aktion) values (current_setting('test.firma')::uuid, 'x', 'INSERT');
  raise exception 'FEHLER: Protokoll von Hand beschrieben';
exception when insufficient_privilege then null; end $$;
reset role;
select set_config('test.uid', '', false);
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.personal_abwesenheiten (firma_id, personal_id, von, bis) values (:'firma', :'p_berlin', current_date, current_date + 10);
select pruefe((select count(*) = 1 from public.personal_abwesenheiten where personal_id = :'p_berlin'), 'Bearbeiter trägt Urlaub am eigenen Standort ein');
do $$ begin
  insert into public.personal_abwesenheiten (firma_id, personal_id, von, bis)
    select current_setting('test.firma')::uuid, id, current_date, current_date + 1 from public.personal where vorname = 'Protokoll' and nachname = 'Hamburg';
  if found then raise exception 'FEHLER: Urlaub an fremdem Standort eingetragen'; end if;
exception when insufficient_privilege or check_violation then null; end $$;
select pruefe((select count(*) = 0 from public.aenderungsprotokoll), 'Bearbeiter sieht das Änderungsprotokoll nicht');
select pruefe((select ansprechpartner = 'Frau Berg' from public.bereiche where id = :'berlin'), 'Ansprechpartner des Standorts ist für das Team sichtbar');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.aenderungsprotokoll), 'Fremde Firma sieht kein Protokoll');
select pruefe((select count(*) = 0 from public.personal_abwesenheiten), 'Fremde Firma sieht keine Abwesenheiten');
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*) >= 1 from public.aenderungsprotokoll where bereich = 'personal_abwesenheiten' and datensatz = 'Protokoll Berlin'), 'Inhaber sieht den eingetragenen Urlaub im Protokoll');
reset role;
select pruefe((select count(*) = 0 from public.aenderungsprotokoll where user_id is null), 'Hintergrundänderungen ohne Person werden nicht protokolliert');
select set_config('test.uid', '', false);
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';

-- Search profile (H1–H3): only owners/administration change exclusions and further profiles; preview for them only.
reset role;
select set_config('test.uid', '', false);
insert into public.suchprofile (firma_id, name, einstellungen) values (:'firma', 'Perlease', '{"leistungen": [{"name": "Reinigung", "cpv": [], "woerter": ["reinigung"]}]}')
  on conflict do nothing;
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,beschreibung,link,auftraggeber,auftraggeber_id,cpv,plz,status,roh) values
('test:v1','bks','v1','1',now() - interval '2 days','Unterhaltsreinigung Rathaus','Reinigung der Büros','https://example.org/v1','Stadt A','a',array['90910000'],array['10115'],'offen','{"tender": {"value": {"amount": 120000}}}'),
('test:v2','bks','v2','1',now() - interval '3 days','Glasreinigung Schule','Fenster','https://example.org/v2','Stadt B','b',array['90911300'],array['20095'],'offen','{"tender": {"value": {"amount": 20000}}}'),
('test:v3','bks','v3','1',now() - interval '30 days','Reinigung alt','x','https://example.org/v3','Stadt C','c',array['90910000'],array['10115'],'offen','{}');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe(public.suchprofil_ausschluss(:'firma', 'Fenster') = '["fenster"]'::jsonb, 'Ausschlusswort per Daumen gespeichert');
select pruefe(public.suchprofil_ausschluss(:'firma', 'fenster', true) = '[]'::jsonb, 'Ausschlusswort wieder entfernt');
select public.suchprofil_zusatz(:'firma', '[{"id": "a1b2c3d4-0000-4000-8000-000000000001", "name": "Winterdienst", "woerter": ["winterdienst"]}]');
select pruefe((select einstellungen->'zusatzprofile'->0->>'name' = 'Winterdienst' and einstellungen->'leistungen' is not null from public.suchprofile where firma_id = :'firma' and bereich_id is null), 'Weiteres Suchprofil gespeichert, Hauptprofil bleibt');
do $$ begin
  perform public.suchprofil_zusatz(current_setting('test.firma')::uuid, '[{},{},{},{}]');
  raise exception 'FEHLER: mehr als 3 weitere Suchprofile';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select pruefe((select count(*) = 2 from public.suchprofil_vorschau(:'firma', '(?<!\w)reinigung')), 'Vorschau findet die Reinigungen der letzten 7 Tage');
select pruefe((select array_agg(id) = array['test:v1'] from public.suchprofil_vorschau(:'firma', '(?<!\w)reinigung', 'fenster', '{}', array['10'])), 'Vorschau beachtet Ausschluss und Gebiet');
select pruefe((select array_agg(id) = array['test:v1'] from public.suchprofil_vorschau(:'firma', '(?!x)x', '', array['9091'], '{}', 50000, null, false)), 'Vorschau beachtet Kennziffern und Mindestwert (ohne Wertangabe ausgeblendet)');
select test_als('00000000-0000-0000-0000-00000000000b');
do $$ begin
  perform public.suchprofil_ausschluss(current_setting('test.firma')::uuid, 'test');
  raise exception 'FEHLER: Bearbeiter ändert das Suchprofil';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select pruefe((select count(*) = 0 from public.suchprofil_vorschau(:'firma', '(?<!\w)reinigung')), 'Bearbeiter bekommt keine Vorschau');
reset role;
select set_config('test.uid', '', false);
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';

-- AÜG-Wächter (N13): assignments follow the worker's location rights; staff-only members and other firms see nothing.
reset role;
select set_config('test.uid', '', false);
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.ueberlassungen (firma_id, personal_id, entleiher, von) values (:'firma', :'p_berlin', 'Messe Berlin GmbH', current_date - 200);
select pruefe((select count(*) = 1 from public.ueberlassungen), 'Bearbeiter trägt Überlassung am eigenen Standort ein');
do $$ begin
  insert into public.ueberlassungen (firma_id, personal_id, entleiher, von)
    select current_setting('test.firma')::uuid, id, 'Hafen Hamburg', current_date from public.personal where vorname = 'Protokoll' and nachname = 'Hamburg';
  if found then raise exception 'FEHLER: Überlassung an fremdem Standort'; end if;
exception when insufficient_privilege or check_violation then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*) = 1 from public.aenderungsprotokoll where bereich = 'ueberlassungen' and datensatz = 'Protokoll Berlin bei Messe Berlin GmbH'), 'Protokoll nennt Person und Entleiher');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.ueberlassungen), 'Fremde Firma sieht keine Überlassungen');
reset role;
select set_config('test.uid', '', false);
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';

-- Settings and account (I1–I4): own name and function, notification settings, deleting one's own login.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select public.mein_profil(:'firma', '  Benjamin   Schiffer ', 'Geschäftsführung');
select pruefe((select anzeigename = 'Benjamin Schiffer' and funktion = 'Geschäftsführung' and rolle = 'inhaber' from public.mitglieder where firma_id = :'firma' and user_id = '00000000-0000-0000-0000-00000000000a'), 'Eigener Name und Funktion geändert, Rolle bleibt');
insert into public.benachrichtigungen (firma_id, user_id, stunde, kanal, sofort_ab, ruhe_von, ruhe_bis, fristen)
  values (:'firma', '00000000-0000-0000-0000-00000000000a', 8, 'push', 8, 20, 7, false)
  on conflict (firma_id, user_id) do update set sofort_ab = 8, ruhe_von = 20, ruhe_bis = 7, fristen = false;
select pruefe((select sofort_ab = 8 and ruhe_von = 20 and not fristen from public.benachrichtigungen where user_id = '00000000-0000-0000-0000-00000000000a' and firma_id = :'firma'), 'Benachrichtigung fein eingestellt');
do $$ begin
  perform public.konto_loeschen();
  raise exception 'FEHLER: letzter Inhaber mit Team konnte sein Konto löschen';
exception when raise_exception then if sqlerrm <> 'LETZTER_INHABER' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
do $$ begin
  perform public.mein_profil(current_setting('test.firma')::uuid, 'Eindringling', 'x');
  raise exception 'FEHLER: fremder Name gesetzt';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000000e');
select pruefe((select cardinality(public.konto_loeschen()) = 1), 'Allein-Inhaber löscht sein Konto, seine Firma geht mit');
reset role;
select pruefe(not exists (select 1 from auth.users where id = '00000000-0000-0000-0000-00000000000e') and not exists (select 1 from public.firmen where id = :'selbst'), 'Konto und eigene Firma sind gelöscht');
select set_config('test.uid', '', false);

-- N2: funding programmes are shared, assessments belong to the firm; staff marks only the column "stand".
reset role;
insert into public.foerderprogramme (id, titel, link, veroeffentlicht) values
  ('https://www.foerderdatenbank.de/p1', 'Digital Jetzt', 'https://www.foerderdatenbank.de/p1', current_date);
insert into public.foerder_bewertungen (firma_id, programm_id, punkte, grund) values (:'firma', 'https://www.foerderdatenbank.de/p1', 8, 'Passt');
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
do $$ begin
  insert into public.foerderprogramme (id, titel, link) values ('x', 'Fremd', 'https://example.org/x');
  raise exception 'FEHLER: Förderprogramm mit fremdem Link';
exception when check_violation then null; end $$;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
update public.foerder_bewertungen set stand = 'gemerkt' where firma_id = :'firma';
select pruefe((select stand = 'gemerkt' from public.foerder_bewertungen where firma_id = :'firma'), 'Bearbeiter merkt ein Förderprogramm');
do $$ begin
  update public.foerder_bewertungen set punkte = 10;
  raise exception 'FEHLER: Punkte der KI-Bewertung geändert';
exception when insufficient_privilege then null; when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.foerder_bewertungen), 'Fremde Firma sieht keine Förderbewertungen');
update public.foerder_bewertungen set stand = 'ausgeblendet';
reset role;
select pruefe((select stand = 'gemerkt' from public.foerder_bewertungen where firma_id = :'firma'), 'Fremde Firma ändert keine Förderbewertung');

-- N3: contract end from the award notice, the announced period or award date plus duration; radar by profile.
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,beschreibung,link,auftraggeber,auftraggeber_id,cpv,plz,status,zuschlaege,vertragsende,roh) values
('test:r1','bks','r1','1',now() - interval '20 days','Unterhaltsreinigung Kita','Reinigung','https://example.org/r1','Stadt R','r',array['90910000'],array['10115'],'vergeben',
  '[{"id":"1","datum":"2026-10-01T00:00:00Z","gewinner":["Blitz GmbH"],"wert":240000,"waehrung":"EUR"}]', (current_date + 400), '{}'),
('test:r2','bks','r2','1',now() - interval '20 days','Glasreinigung Schule','Reinigung der Fenster','https://example.org/r2','Stadt S','s',array['90911300'],array['10117'],'vergeben',
  '[{"id":"2","datum":"2026-10-15T00:00:00Z","gewinner":["Klar AG"],"wert":null,"waehrung":"EUR"}]', null,
  '{"tender": {"lots": [{"contractPeriod": {"durationInDays": 365, "maxExtentDate": "2029-10-15"}}, {"contractPeriod": {"durationInDays": "kaputt"}}]}}'),
('test:r3','bks','r3','1',now() - interval '20 days','Reinigung Hallenbad','Reinigung','https://example.org/r3','Stadt R','r',array['90910000'],array['80331'],'vergeben',
  '[]', null, '{"tender": {"contractPeriod": {"startDate": "2026-11-01", "endDate": "2030-10-31"}}}'),
('test:r4','bks','r4','1',now() - interval '20 days','Reinigung offen','Reinigung','https://example.org/r4','Stadt R','r',array['90910000'],array['10115'],'offen',
  '[]', null, '{"tender": {"contractPeriod": {"durationInDays": 100}}}');
select pruefe((select laufzeit_art = 'vertrag' and laufzeit_ende = current_date + 400 from public.vergabekatalog where id = 'test:r1'), 'Vertragsende aus dem Vertrag');
select pruefe((select laufzeit_art = 'geschaetzt' and laufzeit_ende = date '2027-10-15' and verlaengerung_bis = date '2029-10-15' from public.vergabekatalog where id = 'test:r2'), 'Vertragsende aus Zuschlag plus Laufzeit, Verlängerung bis');
select pruefe((select laufzeit_art = 'bekanntmachung' and laufzeit_ende = date '2030-10-31' from public.vergabekatalog where id = 'test:r3'), 'Vertragsende aus der Bekanntmachung');
select pruefe((select laufzeit_ende is null from public.vergabekatalog where id = 'test:r4'), 'Ohne Zuschlag keine geschätzte Laufzeit');
insert into public.vergabekatalog (id,quelle,quelle_id,version,quell_datum,titel,beschreibung,link,auftraggeber,auftraggeber_id,cpv,plz,status) values
('test:r5','bks','r5','1',now(),'Unterhaltsreinigung Kitas 2027','Reinigung','https://example.org/r5','Stadt R','r',array['90919200'],array['10115'],'offen');
update public.vergabekatalog set quell_datum = now() - interval '200 days' where id = 'test:r1';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select array_agg(id order by ende) = array['test:r2','test:r1'] from public.neuausschreibung_radar(:'firma', '(?<!\w)reinigung', '', '{}', array['10'], 24)), 'Radar: passende Verträge im Gebiet, nach Ende sortiert');
select pruefe((select neu_id = 'test:r5' from public.neuausschreibung_radar(:'firma', '(?<!\w)reinigung', '', '{}', array['10'], 24) where id = 'test:r1'), 'Radar erkennt die schon veröffentlichte Neuausschreibung');
select pruefe((select array_agg(id order by ende) = array['test:r1','test:r3'] from public.neuausschreibung_radar(:'firma', '(?!x)x', 'glas', array['9091'], '{}', 60)), 'Radar mit Kennziffern, Ausschluss und 5 Jahren');
select pruefe((select wert = 240000 and gewinner = 'Blitz GmbH' from public.neuausschreibung_radar(:'firma', '(?<!\w)kita', '', '{}', '{}', 24)), 'Radar zeigt Gewinner und Wert');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.neuausschreibung_radar(:'firma', '(?<!\w)reinigung')), 'Fremde bekommen keinen Radar dieser Firma');
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- N4: contract data follows the tender's location rights; N5: buyer contacts per firm; N6: AI costs per firm.
reset role;
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
update public.vorgaenge set status = 'gewonnen' where titel in ('Messe-Catering ITB', 'Hotel Hamburg');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.vertraege (firma_id, vorgang_id, beginn, ende, option_frist, personen_soll)
  values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), '2026-01-01', '2027-12-31', '2027-09-30', 6);
select pruefe((select personen_soll = 6 from public.vertraege), 'Bearbeiter trägt Vertragsdaten im eigenen Bereich ein');
reset role;
select id as hamburg_vorgang from public.vorgaenge where titel = 'Hotel Hamburg' \gset
select set_config('test.hh', :'hamburg_vorgang', false);
set role authenticated;
do $$ begin
  insert into public.vertraege (firma_id, vorgang_id, ende) values (current_setting('test.firma')::uuid, current_setting('test.hh')::uuid, '2027-01-01');
  raise exception 'FEHLER: Vertrag im fremden Bereich';
exception when insufficient_privilege then null; end $$;
do $$ begin
  update public.vertraege set beginn = '2028-01-01';
  raise exception 'FEHLER: Ende vor Beginn';
exception when check_violation then null; end $$;
insert into public.auftraggeber_kontakte (firma_id, auftraggeber_schluessel, name, telefon) values (:'firma', 'bks:abc', 'Frau Meier', '030 123');
select pruefe((select count(*) = 1 from public.auftraggeber_kontakte), 'Kontakt beim Auftraggeber gespeichert');
select pruefe((select count(*) = 0 from public.ki_kosten_firma(:'firma')), 'Bearbeiter sieht keine KI-Kosten');
reset role;
-- Probezeit-Schutz: a new firm is in demo mode (no AI); a unique website gives a 5.50 $ trial budget.
select pruefe((select ki_budget_usd = 0 from public.firmen where id = :'firma'), 'Neue Firma startet im Demo-Modus ohne KI');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.01, 'test', :'firma') is null, 'Demo-Modus: keine KI-Anfrage');
select pruefe(jarvis_katalog.ki_sperrgrund(:'firma', 0.05) = 'demo', 'Sperrgrund Demo-Modus');
update public.firmen set website = 'https://www.test-reinigung.example/kontakt' where id = :'firma';
select pruefe((select ki_budget_usd = 5.50 from public.firmen where id = :'firma'), 'Mit eigener Website: Probezeit mit 5,50 $ KI');
insert into public.firmen (name, website) values ('Zweite Anmeldung', 'https://test-reinigung.example') returning id as zweite \gset
select pruefe((select ki_budget_usd = 0 from public.firmen where id = :'zweite'), 'Gleiche Website: keine zweite Probezeit');
update public.firmen set website = 'https://gmail.com' where id = :'zweite';
select pruefe((select ki_budget_usd = 0 from public.firmen where id = :'zweite'), 'Freemail-Domain zählt nicht');
delete from public.firmen where id = :'zweite';
select pruefe(jarvis_katalog.ki_reservieren_fuer(6, 'test', :'firma') is null, 'Mehr als das Probe-Kontingent geht nicht');
select pruefe(jarvis_katalog.ki_sperrgrund(:'firma', 6) = 'probe' and jarvis_katalog.ki_sperrgrund(:'firma', 0.05) is null, 'Sperrgrund Probezeit nur, wenn sie aufgebraucht ist');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.01, 'test', :'firma') is not null, 'KI-Buchung mit Firma');
select pruefe((select count(*) = 1 from jarvis_katalog.ki_kosten where firma_id = :'firma'), 'KI-Buchung ist der Firma zugeordnet');
-- KI-Kostenbremse nach Plan: Monatskontingent für bezahlte Pläne, gemeinsamer Topf für Gratis-Firmen.
select current_setting('test.uid', true) as alt_uid \gset
select set_config('test.uid', '', false);
insert into public.firmen (name, paket, ki_budget_usd) values ('Zahlt Basis', 'basis', 0) returning id as zahlt \gset
select pruefe(jarvis_katalog.ki_reservieren_fuer(2, 'test', :'zahlt') is not null, 'Basis: KI trotz Demo-Wert, weil der Plan zählt');
insert into jarvis_katalog.ki_kosten (zweck, reserviert, verbraucht, firma_id) values ('test', 0, 7.5, :'zahlt'); -- verbraucht zählt fürs Kontingent, reserviert 0 lässt die Tagesgrenze in Ruhe
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.6, 'test', :'zahlt') is null, 'Basis: über 10 $ im Monat keine KI mehr');
select pruefe(jarvis_katalog.ki_sperrgrund(:'zahlt', 0.6) = 'plan', 'Sperrgrund Planekontingent');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.4, 'test', :'zahlt') is not null, 'Basis: bis 10 $ im Monat erlaubt');
update jarvis_katalog.ki_kosten set zeit = now() - interval '40 days' where firma_id = :'zahlt';
select pruefe(jarvis_katalog.ki_reservieren_fuer(2, 'test', :'zahlt') is not null, 'Im neuen Monat wieder Kontingent');
update public.firmen set paket = 'business' where id = :'zahlt';
select pruefe((select jarvis_katalog.ki_planbudget(paket) = 60 from public.firmen where id = :'zahlt'), 'Business mit eigenem Planwert, 60 $');
insert into public.firmen (name, ki_budget_usd) values ('Gratis A', 5.50) returning id as gratis_a \gset
insert into public.firmen (name, ki_budget_usd) values ('Gratis B', 5.50) returning id as gratis_b \gset
insert into jarvis_katalog.ki_kosten (zweck, reserviert, verbraucht, firma_id) values ('test', 0, 19.8, :'gratis_a');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.3, 'test', :'gratis_b') is null, 'Gratis-Topf (20 $ im Monat, alle Gratis-Firmen zusammen) ist leer');
select pruefe(jarvis_katalog.ki_sperrgrund(:'gratis_b', 0.3) = 'topf', 'Sperrgrund Gratis-Topf');
select pruefe((select count(*) = 1 from jarvis_intern.fehler_meldungen where art = 'budget' and text like 'Gratis-KI-Topf%'), 'Betreiber bekommt eine Meldung zum leeren Gratis-Topf');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.3, 'test', :'gratis_b') is null and (select count(*) = 1 from jarvis_intern.fehler_meldungen where art = 'budget' and text like 'Gratis-KI-Topf%'), 'Meldung zum Gratis-Topf nur einmal im Monat');
select pruefe(jarvis_katalog.ki_sperrgrund(null, 4) = 'anfrage', 'Sperrgrund zu große Einzelanfrage');
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.3, 'test', :'zahlt') is not null, 'Zahlende Firma bekommt trotzdem KI');
update public.firmen set ki_budget_usd = null where id = :'gratis_b';
select pruefe(jarvis_katalog.ki_reservieren_fuer(0.3, 'test', :'gratis_b') is not null, 'Vom Betreiber ohne Grenze: nicht im Gratis-Topf');
insert into jarvis_katalog.ki_budget (monat) values (date_trunc('month', now())::date) on conflict do nothing;
update jarvis_katalog.ki_budget set limit_usd = 0 where monat = date_trunc('month', now())::date;
select pruefe(jarvis_katalog.ki_sperrgrund(:'gratis_b', 0.05) = 'monat', 'Sperrgrund Monatsbudget gesamt');
update jarvis_katalog.ki_budget set limit_usd = 20 where monat = date_trunc('month', now())::date;
select pruefe(jarvis_katalog.ki_sperrgrund(:'gratis_b', 0.05) is null, 'Ohne Grenze und mit Budget: kein Sperrgrund');
delete from jarvis_katalog.ki_kosten where firma_id in (:'zahlt', :'gratis_a', :'gratis_b');
delete from public.firmen where id in (:'zahlt', :'gratis_a', :'gratis_b');
select set_config('test.uid', :'alt_uid', false);
update public.mitglieder set rolle = 'admin' where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select pruefe((select kosten >= 0.01 and anfragen = 1 from public.ki_kosten_firma(:'firma') where zweck = 'test'), 'Admin sieht die KI-Kosten der eigenen Firma');
select pruefe((select (k->>'budget')::numeric = 5.5 and k ? 'sperre' and k->>'sperre' is null from public.ki_kontingent(:'firma') k), 'Kontingent zeigt Budget und keinen Sperrgrund');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.vertraege) and (select count(*) = 0 from public.auftraggeber_kontakte) and (select count(*) = 0 from public.ki_kosten_firma(:'firma')), 'Fremde Firma sieht keine Verträge, Kontakte oder Kosten');
reset role;
update public.mitglieder set rolle = 'bearbeiter', aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- N7: text modules per firm; N9: bill of quantities with prices only with finance rights.
reset role;
update public.mitglieder set aktiv = true, finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.textbausteine (firma_id, titel, kategorie, text) values (:'firma', 'Firmenvorstellung', 'Einleitung', '{{FIRMA}} ist seit 2010 am Markt.');
select pruefe((select count(*) = 1 from public.textbausteine), 'Bearbeiter legt einen Textbaustein an');
do $$ begin
  insert into public.leistungsverzeichnisse (firma_id, vorgang_id, dateiname, struktur)
    values (current_setting('test.firma')::uuid, (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), 'LV.X83', '[]');
  raise exception 'FEHLER: LV ohne Finanzfreigabe gespeichert';
exception when insufficient_privilege then null; end $$;
reset role;
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
insert into public.leistungsverzeichnisse (firma_id, vorgang_id, dateiname, struktur, preise)
  values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), 'LV.X83', '[{"k":"p","id":"P1"}]', '{"P1": 12.5}');
select pruefe((select (preise->>'P1')::numeric = 12.5 from public.leistungsverzeichnisse), 'Mit Finanzfreigabe: LV mit Preisen gespeichert');
do $$ begin
  insert into public.leistungsverzeichnisse (firma_id, vorgang_id, dateiname, struktur)
    values (current_setting('test.firma')::uuid, current_setting('test.hh')::uuid, 'LV.X83', '[]');
  raise exception 'FEHLER: LV im fremden Standort';
exception when insufficient_privilege then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.textbausteine) and (select count(*) = 0 from public.leistungsverzeichnisse), 'Fremde Firma sieht keine Textbausteine und kein LV');
reset role;
update public.mitglieder set finanzen = false, aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- N10: typed appointments and bidder questions; N11: partners, requests, prices only with finance rights.
reset role;
update public.mitglieder set aktiv = true, finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.eigene_termine (firma_id, vorgang_id, titel, zeit, art, ort)
  values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), 'Besichtigung Halle 7', now() + interval '3 days', 'besichtigung', 'Halle 7, Tor B');
select pruefe((select art = 'besichtigung' and ort = 'Halle 7, Tor B' from public.eigene_termine where titel = 'Besichtigung Halle 7'), 'Termin mit Art und Ort gespeichert');
insert into public.bieterfragen (firma_id, vorgang_id, frage) values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), 'Ist eine Besichtigung Pflicht?');
update public.bieterfragen set status = 'beantwortet', antwort = 'Nein.' where frage like 'Ist eine%';
select pruefe((select status = 'beantwortet' from public.bieterfragen), 'Bieterfrage gestellt und Antwort eingetragen');
do $$ begin
  insert into public.bieterfragen (firma_id, vorgang_id, frage) values (current_setting('test.firma')::uuid, current_setting('test.hh')::uuid, 'Frage im fremden Standort');
  raise exception 'FEHLER: Bieterfrage im fremden Standort';
exception when insufficient_privilege then null; end $$;
insert into public.partner (firma_id, name, gewerke) values (:'firma', 'Elektro Kaya', array['Elektro']);
insert into public.partner_anfragen (firma_id, vorgang_id, partner_id, los)
  values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), (select id from public.partner where name = 'Elektro Kaya'), 'Los 2');
select pruefe((select count(*) = 1 from public.partner_anfragen), 'Anfrage an Partner gespeichert');
do $$ begin
  insert into public.partner_preise (firma_id, anfrage_id, preis) values (current_setting('test.firma')::uuid, (select id from public.partner_anfragen limit 1), 1000);
  raise exception 'FEHLER: Partnerpreis ohne Finanzfreigabe';
exception when insufficient_privilege then null; end $$;
reset role;
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
insert into public.partner_preise (firma_id, anfrage_id, preis) values (:'firma', (select id from public.partner_anfragen limit 1), 12500);
select pruefe((select preis = 12500 from public.partner_preise), 'Mit Finanzfreigabe: Partnerpreis gespeichert');
reset role;
update public.mitglieder set finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select pruefe((select count(*) = 0 from public.partner_preise), 'Ohne Finanzfreigabe kein Partnerpreis sichtbar');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.bieterfragen) and (select count(*) = 0 from public.partner) and (select count(*) = 0 from public.partner_anfragen), 'Fremde Firma sieht keine Bieterfragen, Partner oder Anfragen');
do $$ begin
  insert into public.partner_anfragen (firma_id, vorgang_id, partner_id) select v.firma_id, v.id, (select id from public.partner limit 1) from public.vorgaenge v limit 1;
  if found then raise exception 'FEHLER: fremde Anfrage'; end if;
exception when insufficient_privilege or not_null_violation then null; end $$;
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- T1–T6: company profile for admins, key figures only with finance rights, proofs and instructions per location.
reset role;
update public.mitglieder set aktiv = true, finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.p_hh', :'p_hamburg', false);
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.firmenprofil (firma_id, rechtsform, gruendungsjahr, mitarbeiter) values (:'firma', 'GmbH', 2009, 400);
insert into public.firmen_kennzahlen (firma_id, jahr, umsatz, beschaeftigte) values (:'firma', 2025, 12500000, 390);
insert into public.firmen_zertifikate (firma_id, art, bezeichnung, nummer, gueltig_bis) values (:'firma', 'pq_vob', 'Präqualifikation VOB', '010.123456', '2027-06-30');
insert into public.unterweisungen (firma_id, titel, intervall_monate) values (:'firma', 'Arbeitsschutz', 12);
select pruefe((select count(*) = 1 from public.firmen_kennzahlen), 'Inhaber pflegt Umsatz und Beschäftigte');
update public.firmen set strasse = 'Hauptstraße 1' where id = :'firma';
do $$ begin
  update public.firmen set paket = 'pro' where id = current_setting('test.firma')::uuid;
  raise exception 'FEHLER: Inhaber ändert den Plan selbst';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select pruefe((select strasse = 'Hauptstraße 1' and paket <> 'pro' from public.firmen where id = :'firma'), 'Inhaber ändert die Anschrift, aber nicht den Plan');
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select rechtsform = 'GmbH' from public.firmenprofil) and (select count(*) = 1 from public.firmen_zertifikate), 'Bearbeiter sieht Firmenprofil und Zertifikate');
select pruefe((select count(*) = 0 from public.firmen_kennzahlen), 'Ohne Finanzfreigabe kein Umsatz');
update public.firmenprofil set rechtsform = 'AG';
select pruefe((select rechtsform = 'GmbH' from public.firmenprofil), 'Bearbeiter ändert das Firmenprofil nicht');
update public.personal set beschaeftigung = 'teilzeit', wochenstunden = 20, fuehrerschein = '{B,C1}', sprachen = '{Deutsch,Türkisch}', wohn_plz = '10115' where id = :'p_berlin';
select pruefe((select beschaeftigung = 'teilzeit' and wohn_plz = '10115' from public.personal where id = :'p_berlin'), 'Personalakte mit neuen Feldern gepflegt');
insert into public.personal_nachweise (firma_id, personal_id, bezeichnung, gueltig_bis) values (:'firma', :'p_berlin', 'Staplerschein', '2028-01-31');
-- D2: no file copy of criminal records or health certificates (only the date of sight).
do $$ begin
  insert into public.personal_nachweise (firma_id, personal_id, bezeichnung, datei_name, datei_mime, datei_groesse) values (current_setting('test.firma')::uuid, (select id from public.personal where firma_id = current_setting('test.firma')::uuid limit 1), 'Erweitertes Führungszeugnis', 'fz.pdf', 'application/pdf', 1000);
  raise exception 'FEHLER: Kopie eines Führungszeugnisses gespeichert';
exception when check_violation then null; end $$;
insert into public.unterweisung_teilnahmen (firma_id, unterweisung_id, personal_id, datum) values (:'firma', (select id from public.unterweisungen limit 1), :'p_berlin', '2026-10-15');
select pruefe((select count(*) = 1 from public.personal_nachweise) and (select count(*) = 1 from public.unterweisung_teilnahmen), 'Nachweis und Unterweisung im eigenen Standort');
-- A-M9: a briefing with recent attendance cannot be deleted (proof of instruction), only archived.
do $$ begin
  delete from public.unterweisungen where id = (select unterweisung_id from public.unterweisung_teilnahmen limit 1);
  raise exception 'FEHLER: Unterweisung mit Teilnahmen gelöscht';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.personal_nachweise (firma_id, personal_id, bezeichnung) values (current_setting('test.firma')::uuid, current_setting('test.p_hh')::uuid, 'Erste Hilfe');
  raise exception 'FEHLER: Nachweis im fremden Standort';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.unterweisung_teilnahmen (firma_id, unterweisung_id, personal_id, datum) values (current_setting('test.firma')::uuid, (select id from public.unterweisungen limit 1), current_setting('test.p_hh')::uuid, '2026-10-15');
  raise exception 'FEHLER: Unterweisung im fremden Standort';
exception when insufficient_privilege then null; end $$;
do $$ begin
  update public.personal set wohn_plz = '1011' where vorname = 'Protokoll' and nachname = 'Berlin';
  raise exception 'FEHLER: ungültige PLZ';
exception when check_violation then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.firmenprofil) and (select count(*) = 0 from public.firmen_zertifikate) and (select count(*) = 0 from public.personal_nachweise) and (select count(*) = 0 from public.unterweisungen), 'Fremde Firma sieht weder Profil noch Personalakte');
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- T12–T16: cover, tasks, equipment; a staff member sees and requests only their own data.
reset role;
update public.mitglieder set aktiv = true, rolle = 'bearbeiter' where user_id = '00000000-0000-0000-0000-00000000000b';
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000e1', 'einsatz@perlease.test');
insert into public.mitglieder (firma_id, user_id, rolle, aktiv) values (:'firma', '00000000-0000-0000-0000-0000000000e1', 'mitarbeiter', true);
update public.personal set user_id = '00000000-0000-0000-0000-0000000000e1' where id = :'p_berlin';
insert into public.ueberlassungen (firma_id, personal_id, entleiher, von) values (:'firma', :'p_berlin', 'Messe Berlin', '2026-10-01'), (:'firma', :'p_hamburg', 'Fremder Kunde', '2026-10-01');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.vertretungen (firma_id, user_id, vertreter_id, von, bis) values (:'firma', '00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-00000000000a', '2026-11-10', '2026-11-20');
do $$ begin
  insert into public.vertretungen (firma_id, user_id, vertreter_id, von, bis) values (current_setting('test.firma')::uuid, '00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000b', '2026-11-10', '2026-11-20');
  raise exception 'FEHLER: Bearbeiter trägt Vertretung für jemand anderen ein';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.vertretungen (firma_id, user_id, vertreter_id, von, bis) values (current_setting('test.firma')::uuid, '00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000e1', '2026-11-10', '2026-11-20');
  raise exception 'FEHLER: Einsatzkraft als Vertretung';
exception when insufficient_privilege then null; end $$;
insert into public.aufgaben (firma_id, vorgang_id, titel, zustaendig_id, faellig) values (:'firma', (select id from public.vorgaenge where titel = 'Messe-Catering ITB'), 'Preisblatt ausfüllen', '00000000-0000-0000-0000-00000000000b', '2026-11-12');
do $$ begin
  insert into public.aufgaben (firma_id, vorgang_id, titel) values (current_setting('test.firma')::uuid, current_setting('test.hh')::uuid, 'Fremde Aufgabe');
  raise exception 'FEHLER: Aufgabe zu fremder Ausschreibung';
exception when insufficient_privilege then null; end $$;
insert into public.betriebsmittel (firma_id, art, bezeichnung, kennung, naechste_pruefung) values (:'firma', 'fahrzeug', 'VW Crafter', 'B-JV 123', '2027-03-31');
select pruefe((select count(*) = 1 from public.vertretungen) and (select count(*) = 1 from public.aufgaben) and (select count(*) = 1 from public.betriebsmittel), 'Vertretung, Aufgabe und Fahrzeug gespeichert');
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 1 and min(vorname) = 'Protokoll' from public.personal), 'Einsatzkraft sieht nur den eigenen Personaldatensatz');
select pruefe((select count(*) = 2 and bool_and(entleiher like 'Messe Berlin%') from public.ueberlassungen), 'Einsatzkraft sieht nur eigene Einsätze');
insert into public.personal_abwesenheiten (firma_id, personal_id, von, bis, grund, status) values (:'firma', :'p_berlin', current_date + 30, current_date + 40, 'urlaub', 'beantragt');
do $$ begin
  insert into public.personal_abwesenheiten (firma_id, personal_id, von, bis, grund, status) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), current_date + 50, current_date + 51, 'urlaub', 'bestaetigt');
  raise exception 'FEHLER: Einsatzkraft bestätigt den eigenen Urlaub';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.personal_abwesenheiten (firma_id, personal_id, von, bis, grund, status) values (current_setting('test.firma')::uuid, current_setting('test.p_hh')::uuid, current_date + 50, current_date + 51, 'urlaub', 'beantragt');
  raise exception 'FEHLER: Urlaub für fremde Person';
exception when insufficient_privilege then null; end $$;
insert into public.personal_nachweise (firma_id, personal_id, bezeichnung, gueltig_bis) values (:'firma', :'p_berlin', 'Erste Hilfe', '2028-05-01');
select pruefe((select count(*) = 2 from public.personal_nachweise), 'Einsatzkraft lädt eigenen Nachweis hoch und sieht ihre Nachweise');
select pruefe((select count(*) = 0 from public.aufgaben) and (select count(*) = 0 from public.betriebsmittel) and (select count(*) = 0 from public.vertretungen) and (select count(*) = 0 from public.unterweisungen), 'Einsatzkraft sieht keine Aufgaben, Geräte, Vertretungen oder Unterweisungs-Liste');
select pruefe((select count(*) = 1 from public.meine_unterweisungen(:'firma') where letzte = '2026-10-15'), 'Einsatzkraft sieht ihre Unterweisungen');
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-0000000000e1';
set role authenticated;
select pruefe((select count(*) = 0 from public.personal) and (select count(*) = 0 from public.meine_unterweisungen(:'firma')), 'Gesperrte Einsatzkraft sieht nichts mehr');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.aufgaben) and (select count(*) = 0 from public.betriebsmittel) and (select count(*) = 0 from public.vertretungen), 'Fremde Firma sieht nichts davon');
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- T17–T22: time sheets, shifts, notice board, licence checks, digital instructions.
reset role;
update public.mitglieder set aktiv = true, rolle = 'bearbeiter' where user_id = '00000000-0000-0000-0000-00000000000b';
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-0000000000e1';
delete from public.push_warteschlange;
select set_config('test.berlin', :'berlin', false);
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e1');
insert into public.stundenzettel (firma_id, personal_id, datum, beginn, ende, pause_min, einsatz) values (:'firma', :'p_berlin', current_date - 1, '07:00', '15:30', 30, 'Messe Berlin');
do $$ begin
  insert into public.stundenzettel (firma_id, personal_id, datum, beginn, ende, status) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), current_date, '07:00', '15:00', 'freigegeben');
  raise exception 'FEHLER: Einsatzkraft gibt eigene Stunden frei';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.stundenzettel (firma_id, personal_id, datum, beginn, ende) values (current_setting('test.firma')::uuid, current_setting('test.p_hh')::uuid, current_date, '07:00', '15:00');
  raise exception 'FEHLER: Stunden für fremde Person';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.stundenzettel (firma_id, personal_id, datum, beginn, ende) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), current_date + 3, '07:00', '15:00');
  raise exception 'FEHLER: Stunden in der Zukunft';
exception when insufficient_privilege then null; end $$;
do $$ begin
  update public.stundenzettel set status = 'freigegeben';
  raise exception 'FEHLER: Einsatzkraft ändert Status auf freigegeben';
exception when insufficient_privilege then null; end $$;
select pruefe((select count(*) = 1 and bool_and(status = 'erfasst') from public.stundenzettel), 'Einsatzkraft erfasst Stunden, kann sie aber nicht freigeben');
select test_als('00000000-0000-0000-0000-00000000000b');
update public.stundenzettel set status = 'freigegeben', freigegeben_von = '00000000-0000-0000-0000-00000000000b', freigegeben_am = now();
select pruefe((select count(*) = 1 and bool_and(status = 'freigegeben') from public.stundenzettel), 'Bearbeiter gibt Stunden am eigenen Standort frei');
insert into public.schichten (firma_id, bereich_id, personal_id, datum, beginn, ende, ort) values (:'firma', :'berlin', :'p_berlin', current_date + 2, '06:00', '14:00', 'Messe Halle 3');
do $$ begin
  insert into public.schichten (firma_id, bereich_id, personal_id, datum, beginn, ende) values (current_setting('test.firma')::uuid, current_setting('test.berlin')::uuid, current_setting('test.p_hh')::uuid, current_date + 2, '06:00', '14:00');
  raise exception 'FEHLER: Schicht für Person am fremden Standort';
exception when insufficient_privilege then null; end $$;
insert into public.mitteilungen (firma_id, titel, text) values (:'firma', 'Betriebsversammlung', 'Freitag 14 Uhr');
do $$ begin
  insert into public.mitteilungen (firma_id, bereich_id, titel) values (current_setting('test.firma')::uuid, (select id from public.bereiche where name = 'Hamburg' limit 1), 'Fremder Standort');
  raise exception 'FEHLER: Bearbeiter Berlin schreibt für Hamburg';
exception when insufficient_privilege then null; end $$;
update public.personal set firmenwagen = true, probezeit_bis = current_date + 20 where id = :'p_berlin';
insert into public.fuehrerschein_kontrollen (firma_id, personal_id, datum, klassen) values (:'firma', :'p_berlin', current_date, '{B}');
reset role;
insert into public.mitteilungen (firma_id, bereich_id, titel) values (:'firma', :'hamburg', 'Nur Hamburg');
select pruefe((select count(*) = 1 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000e1' and titel like '📅 Neue Schicht%'), 'Neue Schicht landet in der Handy-Warteschlange der Einsatzkraft');
select pruefe((select count(*) = 1 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000e1' and titel like '📌%'), 'Einsatzkraft bekommt nur die Mitteilung für alle, nicht die für Hamburg');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 1 from public.schichten) and (select count(*) = 1 from public.fuehrerschein_kontrollen), 'Einsatzkraft sieht eigene Schicht und eigene Führerscheinkontrolle');
select pruefe(public.schicht_antworten((select id from public.schichten), 'zugesagt'), 'Einsatzkraft sagt die Schicht zu');
select pruefe((select antwort = 'zugesagt' from public.schichten), 'Zusage gespeichert');
update public.schichten set datum = current_date + 9, ort = 'geändert';
select pruefe((select ort = 'Messe Halle 3' from public.schichten), 'Einsatzkraft kann die Schicht selbst nicht ändern');
select pruefe((select count(*) = 1 and min(titel) = 'Betriebsversammlung' from public.mitteilungen), 'Einsatzkraft sieht nur Mitteilungen für alle und ihren Standort');
insert into public.mitteilung_gelesen (mitteilung_id, firma_id) values ((select id from public.mitteilungen), :'firma');
do $$ begin
  insert into public.mitteilungen (firma_id, titel) values (current_setting('test.firma')::uuid, 'Von der Einsatzkraft');
  raise exception 'FEHLER: Einsatzkraft schreibt ans Schwarze Brett';
exception when insufficient_privilege then null; end $$;
select pruefe(public.unterweisung_bestaetigen((select id from public.meine_unterweisungen(:'firma') limit 1)), 'Einsatzkraft bestätigt Unterweisung digital');
select pruefe((select bool_or(digital and letzte = (now() at time zone 'Europe/Berlin')::date) from public.meine_unterweisungen(:'firma')), 'Digitale Bestätigung zählt als Teilnahme von heute');
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 1 from public.mitteilung_gelesen), 'Büro sieht, wer gelesen hat');
select pruefe(not public.schicht_antworten((select id from public.schichten), 'abgesagt'), 'Bürokraft kann nicht für die Einsatzkraft antworten');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.stundenzettel) and (select count(*) = 0 from public.schichten) and (select count(*) = 0 from public.mitteilungen) and (select count(*) = 0 from public.fuehrerschein_kontrollen), 'Fremde Firma sieht keine Stunden, Schichten, Mitteilungen oder Kontrollen');
reset role;
-- Idee 39: team chat per firm, location and site (who is in a room = who reads, writes and gets the notification).
delete from public.push_warteschlange;
insert into public.einsatzorte (firma_id, name) values (:'firma', 'Messe Halle 3') returning id as ort_messe \gset
insert into public.einsatzorte (firma_id, name) values (:'firma', 'Hafen Lager') returning id as ort_hafen \gset
update public.schichten set einsatzort_id = :'ort_messe' where personal_id = :'p_berlin';
select set_config('test.ort_hafen', :'ort_hafen', false);
select set_config('test.hamburg', :'hamburg', false);
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.chat_nachrichten (firma_id, text) values (:'firma', 'Hallo zusammen');
insert into public.chat_nachrichten (firma_id, bereich_id, text) values (:'firma', :'berlin', 'Berlin: Schlüssel liegt im Büro');
insert into public.chat_nachrichten (firma_id, einsatzort_id, text) values (:'firma', :'ort_messe', 'Treffpunkt Eingang Süd');
do $$ begin
  insert into public.chat_nachrichten (firma_id, bereich_id, text) values (current_setting('test.firma')::uuid, current_setting('test.hamburg')::uuid, 'Hamburg?');
  raise exception 'FEHLER: Bearbeiter Berlin schreibt in den Hamburg-Chat';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.chat_nachrichten (firma_id, text, user_id) values (current_setting('test.firma')::uuid, 'Unter fremdem Namen', '00000000-0000-0000-0000-00000000000a');
  raise exception 'FEHLER: Chat-Nachricht unter fremdem Namen';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.chat_nachrichten (firma_id, bereich_id, einsatzort_id, text) values (current_setting('test.firma')::uuid, current_setting('test.berlin')::uuid, current_setting('test.ort_hafen')::uuid, 'Beides');
  raise exception 'FEHLER: Nachricht in zwei Räumen';
exception when insufficient_privilege or check_violation then null; end $$;
reset role;
select pruefe((select count(*) = 3 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000e1' and titel like '💬%'), 'Einsatzkraft bekommt Handy-Nachrichten aus Firma, eigenem Standort und eigenem Einsatzort');
select pruefe((select count(*) = 0 from public.push_warteschlange where user_id in ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-00000000000c') and titel like '💬%'), 'Keine Chat-Nachricht an den Absender oder an fremde Firmen');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 3 from public.chat_nachrichten), 'Einsatzkraft liest Firma, eigenen Standort und eigenen Einsatzort');
insert into public.chat_nachrichten (firma_id, einsatzort_id, text) values (:'firma', :'ort_messe', 'Bin unterwegs');
do $$ begin
  insert into public.chat_nachrichten (firma_id, einsatzort_id, text) values (current_setting('test.firma')::uuid, current_setting('test.ort_hafen')::uuid, 'Fremder Einsatzort');
  raise exception 'FEHLER: Einsatzkraft schreibt in den Chat eines fremden Einsatzorts';
exception when insufficient_privilege then null; end $$;
select pruefe((select bool_or(name = 'Ganze Firma') and bool_or(name = 'Messe Halle 3') and not bool_or(name in ('Hamburg', 'Hafen Lager')) from public.meine_chats(:'firma')), 'Räume der Einsatzkraft: Firma, Standort, eigener Einsatzort');
select pruefe((select sum(ungelesen) = 3 from public.meine_chats(:'firma')), 'Ungelesen zählt fremde Nachrichten, nicht die eigene');
insert into public.chat_gelesen (firma_id, raum) values (:'firma', 'firma');
select pruefe((select ungelesen = 0 from public.meine_chats(:'firma') where bereich_id is null and einsatzort_id is null), 'Nach dem Öffnen ist der Firmen-Chat gelesen');
delete from public.chat_nachrichten where text = 'Hallo zusammen';
select pruefe((select count(*) = 1 from public.chat_nachrichten where text = 'Hallo zusammen'), 'Einsatzkraft löscht keine fremde Nachricht');
delete from public.chat_nachrichten where text = 'Bin unterwegs';
select pruefe((select count(*) = 0 from public.chat_nachrichten where text = 'Bin unterwegs'), 'Einsatzkraft zieht eigene Nachricht zurück');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.chat_nachrichten) and (select count(*) = 0 from public.chat_gelesen) and (select count(*) = 0 from public.meine_chats(:'firma')), 'Fremde Firma sieht keinen Chat');
reset role;
update public.schichten set datum = current_date - 20 where personal_id = :'p_berlin';
update public.mitglieder set rolle = 'leser' where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 2 from public.chat_nachrichten) and not exists (select 1 from public.meine_chats(:'firma') where name = 'Messe Halle 3'), 'Nach 14 Tagen ohne Schicht ist der Einsatzort-Chat weg');
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 0 from public.chat_nachrichten) and (select count(*) = 0 from public.meine_chats(:'firma')), 'Leser (Steuerbüro) ist in keinem Chat');
select test_als('00000000-0000-0000-0000-00000000000a');
delete from public.chat_nachrichten where text = 'Treffpunkt Eingang Süd';
select pruefe((select count(*) = 2 from public.chat_nachrichten), 'Inhaber kann jede Nachricht entfernen');
reset role;
update public.mitglieder set rolle = 'bearbeiter' where user_id = '00000000-0000-0000-0000-00000000000b';
update public.mitglieder set aktiv = false where user_id in ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000e1');
select set_config('test.uid', '', false);

-- T29–T33: customers and sites, hourly rate only with finance access, site info for staff, short-notice absence.
reset role;
update public.mitglieder set aktiv = true, rolle = 'bearbeiter', finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-0000000000e1';
delete from public.push_warteschlange;
delete from public.personal_abwesenheiten where personal_id = :'p_berlin' and status = 'bestaetigt';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.kunden (firma_id, bereich_id, name, ort) values (:'firma', :'berlin', 'Messe Berlin GmbH', 'Berlin') returning id as kunde_berlin \gset
do $$ begin
  insert into public.kunden (firma_id, bereich_id, name) values (current_setting('test.firma')::uuid, (select id from public.bereiche where name = 'Hamburg' limit 1), 'Fremder Kunde');
  raise exception 'FEHLER: Bearbeiter Berlin legt Kunden in Hamburg an';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.kunden_preise (firma_id, kunde_id, satz) values (current_setting('test.firma')::uuid, (select id from public.kunden limit 1), 32.5);
  raise exception 'FEHLER: Verrechnungssatz ohne Finanzfreigabe';
exception when insufficient_privilege then null; end $$;
insert into public.einsatzorte (firma_id, kunde_id, name, strasse, plz, ort, treffpunkt, kleidung) values (:'firma', :'kunde_berlin', 'Messe Halle 3', 'Messedamm 22', '14055', 'Berlin', 'Eingang Süd', 'Schwarz, Sicherheitsschuhe') returning id as ort_halle \gset
-- ausfall_melden counts today in Berlin time; the shift and the reports use the same day (also after 23:00 UTC).
insert into public.schichten (firma_id, bereich_id, personal_id, einsatzort_id, datum, beginn, ende, ort) values (:'firma', :'berlin', :'p_berlin', :'ort_halle', (now() at time zone 'Europe/Berlin')::date, '06:00', '14:00', 'Messe Halle 3');
insert into public.einsatzorte (firma_id, kunde_id, name) values (:'firma', :'kunde_berlin', 'Messe Halle 7');
reset role;
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.kunden_preise (firma_id, kunde_id, satz) values (:'firma', :'kunde_berlin', 32.5);
select pruefe((select count(*) = 1 from public.kunden_preise), 'Mit Finanzfreigabe Verrechnungssatz speichern');
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 0 from public.kunden) and (select count(*) = 0 from public.kunden_preise), 'Einsatzkraft sieht keine Kunden und keine Preise');
select pruefe((select count(*) = 1 and min(treffpunkt) = 'Eingang Süd' from public.einsatzorte), 'Einsatzkraft sieht nur den Einsatzort ihrer Schicht');
insert into public.stundenzettel (firma_id, personal_id, datum, beginn, ende, pause_min, einsatz) values (:'firma', :'p_berlin', current_date, '06:00', '14:00', 30, 'Messe Halle 3');
reset role;
select pruefe((select kunde_id = :'kunde_berlin' from public.stundenzettel where datum = current_date and einsatz = 'Messe Halle 3'), 'Stunden der Einsatzkraft werden über den Einsatzort dem Kunden zugeordnet');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe(public.ausfall_melden((now() at time zone 'Europe/Berlin')::date + 3, '') = -1, 'Ausfall nur für heute oder morgen');
select pruefe(public.ausfall_melden((now() at time zone 'Europe/Berlin')::date, 'Kind krank') = 1, 'Ausfall gemeldet, eine Schicht abgesagt');
select pruefe((select count(*) = 0 from public.personal_abwesenheiten where kurzfristig and notiz <> ''), 'Ausfall speichert keinen Grund (Art. 9 DSGVO)');
select pruefe(public.ausfall_melden((now() at time zone 'Europe/Berlin')::date, '') = -2, 'Ausfall nicht doppelt');
select pruefe((select antwort = 'abgesagt' from public.schichten where datum = (now() at time zone 'Europe/Berlin')::date), 'Schicht des Tages ist abgesagt');
reset role;
select pruefe((select count(*) = 1 and bool_and(kurzfristig and status = 'bestaetigt') from public.personal_abwesenheiten where personal_id = :'p_berlin' and von = (now() at time zone 'Europe/Berlin')::date), 'Kurzfristiger Ausfall als Abwesenheit gespeichert');
select pruefe((select count(*) >= 2 from public.push_warteschlange where titel like '🚨 Ausfall%') and not exists (select 1 from public.push_warteschlange where titel like '🚨 Ausfall%' and user_id = '00000000-0000-0000-0000-0000000000e1'), 'Ausfall geht an Planer und Leitung, nicht an die Einsatzkraft selbst');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.kunden) and (select count(*) = 0 from public.einsatzorte) and (select count(*) = 0 from public.kunden_preise), 'Fremde Firma sieht keine Kunden, Orte oder Preise');
select pruefe(public.ausfall_melden((now() at time zone 'Europe/Berlin')::date, '') = -1, 'Ohne eigene Personalakte kein Ausfall');
reset role;
-- Idea 11: patrol checkpoints and guard log.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.kontrollpunkte (firma_id, einsatzort_id, name) values (:'firma', :'ort_halle', 'Notausgang Nord') returning token as kp_token \gset
select set_config('test.kp', :'kp_token', false);
select set_config('test.p_berlin', :'p_berlin', false);
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 0 from public.kontrollpunkte), 'Einsatzkraft sieht keine Kontrollpunkte (Token geheim)');
select pruefe(public.rundgang_scannen(:'kp_token')->>'punkt' = 'Notausgang Nord', 'Einsatzkraft scannt Kontrollpunkt');
select pruefe(public.rundgang_scannen(:'kp_token') is not null and (select count(*) = 1 from public.rundgang_scans), 'Doppelscan innerhalb einer Minute zählt einmal, eigener Scan sichtbar');
select pruefe(public.rundgang_scannen('falsch') is null, 'Unbekannter Kontrollpunkt');
insert into public.wachbuch (firma_id, einsatzort_id, personal_id, art, text) values (:'firma', :'ort_halle', :'p_berlin', 'vorfall', 'Tür 3 offen vorgefunden, verschlossen');
do $$ begin
  insert into public.wachbuch (firma_id, personal_id, text, zeit) values (current_setting('test.firma')::uuid, current_setting('test.p_berlin', true)::uuid, 'rückdatiert', now() - interval '1 day');
  raise exception 'FEHLER: Wachbuch rückdatierbar';
exception when insufficient_privilege then null; end $$;
do $$ begin
  update public.wachbuch set text = 'geändert';
  if found then raise exception 'FEHLER: Wachbuch nachträglich änderbar'; end if;
exception when insufficient_privilege then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe(public.rundgang_scannen(current_setting('test.kp')) is null and (select count(*) = 0 from public.wachbuch) and (select count(*) = 0 from public.rundgang_scans), 'Fremde Firma: kein Scan, kein Wachbuch');
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*) = 1 from public.rundgang_scans) and (select count(*) = 1 and min(art) = 'vorfall' from public.wachbuch), 'Büro sieht Scans und Wachbuch');
reset role;
update public.mitglieder set aktiv = false, finanzen = false where user_id in ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000e1');
select set_config('test.uid', '', false);

-- T23–T27: PSA, applicants, checklists, leave accounts, ratings.
reset role;
update public.mitglieder set aktiv = true, rolle = 'bearbeiter' where user_id = '00000000-0000-0000-0000-00000000000b';
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-0000000000e1';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.psa_ausgaben (firma_id, personal_id, artikel, groesse, ausgegeben, austausch) values (:'firma', :'p_berlin', 'Sicherheitsschuhe S3', '43', current_date, current_date + 365);
do $$ begin
  insert into public.psa_ausgaben (firma_id, personal_id, artikel, ausgegeben) values (current_setting('test.firma')::uuid, current_setting('test.p_hh')::uuid, 'Helm', current_date);
  raise exception 'FEHLER: PSA für Person am fremden Standort';
exception when insufficient_privilege then null; end $$;
insert into public.bewerber (firma_id, bereich_id, vorname, nachname, beruf) values (:'firma', :'berlin', 'Bea', 'Bewerberin', 'Servicekraft') returning id as bew \gset
update public.bewerber set status = 'absage' where id = :'bew';
select pruefe((select loeschen_ab = (now() at time zone 'Europe/Berlin')::date + 183 from public.bewerber where id = :'bew'), 'Absage setzt Löschdatum in 6 Monaten');
update public.bewerber set status = 'gespraech' where id = :'bew';
select pruefe((select loeschen_ab = (now() at time zone 'Europe/Berlin')::date + 365 from public.bewerber where id = :'bew'), 'Zurück ins Gespräch: Löschdatum nach 12 Monaten ohne Entscheidung');
do $$ begin
  insert into public.bewerber (firma_id, bereich_id, vorname) values (current_setting('test.firma')::uuid, (select id from public.bereiche where name = 'Hamburg' limit 1), 'Fremd');
  raise exception 'FEHLER: Bewerber am fremden Standort';
exception when insufficient_privilege then null; end $$;
insert into public.bewerber_dateien (firma_id, bewerber_id, name, mime, groesse) values (:'firma', :'bew', 'Lebenslauf.pdf', 'application/pdf', 1000);
insert into public.checklisten_punkte (firma_id, personal_id, art, titel) values (:'firma', :'p_berlin', 'einstieg', 'Arbeitsvertrag unterschrieben');
insert into public.urlaubskonten (firma_id, personal_id, jahr, anspruch, uebertrag) values (:'firma', :'p_berlin', 2026, 26, 3);
insert into public.einsatz_bewertungen (firma_id, personal_id, kunde_id, datum, sterne, wieder) values (:'firma', :'p_berlin', (select id from public.kunden limit 1), current_date, 5, 'ja');
select pruefe((select count(*) = 1 from public.psa_ausgaben) and (select count(*) = 1 from public.bewerber) and (select count(*) = 1 from public.checklisten_punkte) and (select count(*) = 1 from public.urlaubskonten) and (select count(*) = 1 from public.einsatz_bewertungen), 'PSA, Bewerber, Checkliste, Urlaubskonto und Bewertung gespeichert');
reset role;
update public.mitglieder set rolle = 'leser' where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 0 from public.bewerber) and (select count(*) = 0 from public.bewerber_dateien), 'Leser sieht keine Bewerber');
-- D1: readers see names, not note, birthday or residence permit of the staff file.
reset role;
update public.personal set notiz = 'Nur Frühschicht', geburtstag = '1990-05-01', aufenthalt_bis = '2027-01-31' where id = :'p_berlin';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
do $$ begin
  perform notiz from public.personal;
  raise exception 'FEHLER: Leser liest Notiz der Personalakte';
exception when insufficient_privilege then null; end $$;
select pruefe((select count(*) > 0 and bool_and(notiz = '' and geburtstag is null and aufenthalt_bis is null) and bool_or(vorname <> '') from public.personal_sicht(current_setting('test.firma')::uuid)), 'Leser: Personalakte ohne Notiz, Geburtstag, Aufenthaltstitel');
select pruefe((select count(*) > 0 from public.personal where vorname <> ''), 'Leser sieht weiter Namen und Personalnummern');
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 1 and min(notiz) = 'Nur Frühschicht' and min(geburtstag) = '1990-05-01' from public.personal_sicht(current_setting('test.firma')::uuid)), 'Einsatzkraft sieht die eigene Akte vollständig, keine fremde');
select test_als('00000000-0000-0000-0000-00000000000b');
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 1 from public.psa_ausgaben) and (select count(*) = 1 and min(anspruch) = 26 from public.urlaubskonten), 'Einsatzkraft sieht eigene PSA und ihr Urlaubskonto');
select pruefe((select count(*) = 0 from public.einsatz_bewertungen) and (select count(*) = 0 from public.bewerber) and (select count(*) = 0 from public.checklisten_punkte), 'Einsatzkraft sieht keine Bewertungen, Bewerber oder Checklisten');
do $$ begin
  insert into public.urlaubskonten (firma_id, personal_id, jahr, anspruch) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), 2027, 60);
  raise exception 'FEHLER: Einsatzkraft setzt sich Urlaubsanspruch';
exception when insufficient_privilege then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.psa_ausgaben) and (select count(*) = 0 from public.bewerber) and (select count(*) = 0 from public.urlaubskonten) and (select count(*) = 0 from public.einsatz_bewertungen), 'Fremde Firma sieht nichts davon');
reset role;
update public.mitglieder set aktiv = false where user_id in ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000e1');
select set_config('test.uid', '', false);

-- T34–T45: invoices, expenses, time account, signatures, customer link, time clock, link invitations, open shifts.
reset role;
update public.mitglieder set aktiv = true, rolle = 'bearbeiter', finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-0000000000e1';
delete from public.push_warteschlange;
delete from public.personal_abwesenheiten where personal_id = :'p_berlin';
update public.personal set berufe = '{Servicekraft}', status = 'verfuegbar' where id = :'p_berlin';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
do $$ begin
  insert into public.rechnungen (firma_id, nummer, monat, datum) values (current_setting('test.firma')::uuid, 'ENTWURF-1', '2026-11', current_date);
  raise exception 'FEHLER: Rechnung ohne Finanzfreigabe';
exception when insufficient_privilege then null; end $$;
insert into public.schichten (firma_id, bereich_id, datum, beginn, ende, ort, beruf) values (:'firma', :'berlin', current_date + 5, '06:00', '14:00', 'Offen Berlin', 'Servicekraft') returning id as offen_ok \gset
insert into public.schichten (firma_id, bereich_id, datum, beginn, ende, ort, beruf) values (:'firma', :'berlin', current_date + 5, '06:00', '14:00', 'Nur Köche', 'Koch') returning id as offen_koch \gset
select set_config('test.offen_koch', :'offen_koch', false);
reset role;
select pruefe((select count(*) = 1 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000e1' and titel like '🔓 Offene Schicht%'), 'Offene Schicht wird nur passenden Einsatzkräften gemeldet');
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
-- GoBD (Rechtsprüfung 03.11.2026): draft → issue with counter number → frozen; cancel instead of delete.
do $$ begin
  insert into public.rechnungen (firma_id, nummer, monat, datum) values (current_setting('test.firma')::uuid, 'RE-2026-0099', '2026-11', current_date);
  raise exception 'FEHLER: Rechnung mit eigener Nummer statt Entwurf';
exception when check_violation or insufficient_privilege then null; end $$;
do $$ begin
  insert into public.rechnungen (firma_id, nummer, monat, datum, status) values (current_setting('test.firma')::uuid, 'ENTWURF-x', '2026-11', current_date, 'ausgestellt');
  raise exception 'FEHLER: Rechnung direkt als ausgestellt angelegt';
exception when check_violation or insufficient_privilege then null; end $$;
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kunde_berlin', 'ENTWURF-a1', '2026-11', current_date, 100) returning id as re1 \gset
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kunde_berlin', 'ENTWURF-a2', '2026-11', current_date, 50) returning id as re_weg \gset
do $$ begin
  perform public.rechnung_ausstellen((select id from public.rechnungen where nummer = 'ENTWURF-a1'));
  raise exception 'FEHLER: Ausstellen ohne Steuernummer';
exception when raise_exception then null; end $$;
reset role;
update public.firmen set strasse = 'Teststr. 1', plz = '10115', ort = 'Berlin' where id = :'firma';
insert into public.firmenprofil (firma_id, steuernummer) values (:'firma', '12/345/67890') on conflict (firma_id) do update set steuernummer = excluded.steuernummer;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select public.rechnung_ausstellen(:'re1') as nr1 \gset
select pruefe(:'nr1' = 'RE-' || extract(year from now() at time zone 'Europe/Berlin')::int || '-0001', 'Ausstellen vergibt die erste Nummer aus dem Zähler');
select pruefe((select status = 'ausgestellt' and absender->>'steuernummer' = '12/345/67890' and empfaenger->>'name' is not null and empfaenger->>'land' = 'DE' and absender->>'land' ~ '^[A-Z]{2}$' and ust_betrag = 19 from public.rechnungen where id = :'re1'), 'Ausgestellte Rechnung friert Absender, Empfänger und Steuer ein');
delete from public.rechnungen where id = :'re_weg';
select pruefe((select count(*) = 0 from public.rechnungen where id = :'re_weg'), 'Entwurf lässt sich löschen');
do $$ begin
  delete from public.rechnungen where nummer like 'RE-%';
  raise exception 'FEHLER: ausgestellte Rechnung gelöscht';
exception when insufficient_privilege then null; end $$;
update public.rechnungen set bezahlt_am = current_date, mahnstufe = 1, gemahnt_am = current_date where id = :'re1';
select pruefe((select bezahlt_am = current_date and mahnstufe = 1 from public.rechnungen where id = :'re1'), 'Zahlungsstatus und Mahnstufe änderbar (Finanzfreigabe)');
reset role;
update public.firmenprofil set steuernummer = '99/999/99999', kleinunternehmer = true where firma_id = :'firma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select absender->>'steuernummer' = '12/345/67890' and not kleinunternehmer and ust_betrag = 19 from public.rechnungen where id = :'re1'), 'Spätere Änderung im Firmenprofil ändert alte Rechnungen nicht');
select public.rechnung_stornieren(:'re1') as nr2 \gset
select pruefe((select art = 'storno' and netto = -100 and ust_betrag = -19 and bezug_nummer = :'nr1' from public.rechnungen where nummer = :'nr2') and (select storniert_durch is not null from public.rechnungen where id = :'re1'), 'Storno erzeugt Gegenrechnung mit eigener Nummer');
select pruefe(right(:'nr2', 4) = '0002', 'Storno-Nummer folgt lückenlos');
do $$ begin
  perform public.rechnung_stornieren((select id from public.rechnungen where art = 'rechnung' and status = 'ausgestellt' limit 1));
  raise exception 'FEHLER: doppelt storniert';
exception when raise_exception then null; end $$;
reset role;
update public.firmenprofil set kleinunternehmer = false where firma_id = :'firma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
-- § 13b: customer owes the VAT → 0 %, frozen with the customer's VAT ID.
reset role;
insert into public.kunden (firma_id, bereich_id, name, ust_13b, ustid) select :'firma', bereich_id, 'Reinigung Partner GmbH', true, 'DE111222333' from public.kunden where id = :'kunde_berlin' returning id as k13b \gset
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'k13b', 'ENTWURF-13b', '2026-11', current_date, 1000) returning id as re13b \gset
select public.rechnung_ausstellen(:'re13b');
select pruefe((select reverse_charge and ust_betrag = 0 and ust_satz = 0 and empfaenger->>'ustid' = 'DE111222333' from public.rechnungen where id = :'re13b'), '§ 13b: Rechnung ohne Umsatzsteuer mit USt-IdNr. des Kunden');
-- Reverse charge EU: only for a customer in another EU country with VAT ID, frozen with its kind.
reset role;
insert into public.kunden (firma_id, bereich_id, name, land, reverse_charge_eu, ustid) select :'firma', bereich_id, 'Wien Personal GmbH', 'AT', true, 'ATU12345678' from public.kunden where id = :'kunde_berlin' returning id as keu \gset
insert into public.kunden (firma_id, bereich_id, name, land, reverse_charge_eu, ustid) select :'firma', bereich_id, 'Zürich AG', 'CH', true, 'CHE123' from public.kunden where id = :'kunde_berlin' returning id as kch \gset
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'keu', 'ENTWURF-eu', '2026-11', current_date, 1000) returning id as reeu \gset
select public.rechnung_ausstellen(:'reeu');
select pruefe((select reverse_charge and reverse_charge_eu and ust_betrag = 0 and empfaenger->>'land' = 'AT' from public.rechnungen where id = :'reeu'), 'Reverse Charge EU: 0 %, Art eingefroren');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kch', 'ENTWURF-ch', '2026-11', current_date, 1000) returning id as rech \gset
do $$ begin
  perform public.rechnung_ausstellen((select id from public.rechnungen where nummer = 'ENTWURF-ch'));
  raise exception 'FEHLER: Reverse Charge EU für die Schweiz';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
-- S17: private customers – the flag is frozen into the invoice; § 13b and private together are refused.
reset role;
insert into public.kunden (firma_id, bereich_id, name, privat) select :'firma', bereich_id, 'Erika Muster', true from public.kunden where id = :'kunde_berlin' returning id as kprivat \gset
do $$ begin
  update public.kunden set ust_13b = true where name = 'Erika Muster';
  raise exception 'FEHLER: privat und 13b';
exception when check_violation then null; end $$;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kprivat', 'ENTWURF-privat', '2026-11', current_date, 100) returning id as reprivat \gset
select public.rechnung_ausstellen(:'reprivat');
select pruefe((select (empfaenger->>'privat')::boolean and ust_betrag = 19 from public.rechnungen where id = :'reprivat'), 'Privatkunde: Kennzeichen in der ausgestellten Rechnung eingefroren');
insert into public.rechnungsvorlagen (firma_id, kunde_id, text, betrag) values (:'firma', :'kunde_berlin', 'Unterhaltsreinigung pauschal', 1200);
insert into public.belege (firma_id, datum, lieferant, kategorie, brutto) values (:'firma', current_date, 'Tankstelle', 'fahrzeug', 80);
select pruefe((select count(*) = 1 from public.belege), 'Beleg mit Finanzfreigabe erfassen');
select pruefe((select count(*) = 1 from public.rechnungsvorlagen), 'Rechnungsvorlage mit Finanzfreigabe anlegen');
do $$ begin
  update public.rechnungen set netto = 1 where nummer like 'RE-%';
  raise exception 'FEHLER: Rechnungsbetrag nachträglich änderbar';
exception when insufficient_privilege then null; end $$;
insert into public.nachweis_freigaben (firma_id, monat, titel, inhalt, token_hash) values (:'firma', '2026-11', 'Messe Berlin', '{"zeilen":[]}', encode(sha256(convert_to('geheim-123', 'UTF8')), 'hex'));
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 1 and min(ort) = 'Offen Berlin' from public.schichten where personal_id is null), 'Einsatzkraft sieht nur passende offene Schichten');
select pruefe(public.schicht_uebernehmen(current_setting('test.offen_koch')::uuid) = 'nicht_passend', 'Unpassende Schicht ist für die Einsatzkraft nicht übernehmbar');
select pruefe(public.schicht_uebernehmen(:'offen_ok') = 'ok', 'Einsatzkraft übernimmt offene Schicht');
select pruefe(public.schicht_uebernehmen(:'offen_ok') = 'vergeben', 'Zweites Übernehmen geht nicht');
insert into public.spesen (firma_id, personal_id, datum, art, betrag) values (:'firma', :'p_berlin', current_date, 'parken', 4.5);
-- S19: flat rates – the amount must match the kilometres or the meal day; one meal flat rate per day.
insert into public.spesen (firma_id, personal_id, datum, art, betrag, km, notiz) values (:'firma', :'p_berlin', current_date, 'km', 12.6, 42, 'Büro → Baustelle');
insert into public.spesen (firma_id, personal_id, datum, art, betrag, vma, mahlzeiten) values (:'firma', :'p_berlin', current_date, 'vma', 16.8, '24h', 2);
do $$ begin
  insert into public.spesen (firma_id, personal_id, datum, art, betrag, km) values (current_setting('test.firma')::uuid, (select id from public.personal where user_id = auth.uid()), current_date, 'km', 50, 42);
  raise exception 'FEHLER: Kilometergeld mit falschem Betrag';
exception when check_violation then null; end $$;
do $$ begin
  insert into public.spesen (firma_id, personal_id, datum, art, betrag, vma) values (current_setting('test.firma')::uuid, (select id from public.personal where user_id = auth.uid()), current_date - 1, 'vma', 28, '8h');
  raise exception 'FEHLER: Verpflegungspauschale zu hoch';
exception when check_violation then null; end $$;
do $$ begin
  insert into public.spesen (firma_id, personal_id, datum, art, betrag, vma) values (current_setting('test.firma')::uuid, (select id from public.personal where user_id = auth.uid()), current_date, 'vma', 14, '8h');
  raise exception 'FEHLER: zwei Verpflegungspauschalen am selben Tag';
exception when unique_violation then null; end $$;
do $$ begin
  insert into public.spesen (firma_id, personal_id, datum, betrag, status) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), current_date, 10, 'freigegeben');
  raise exception 'FEHLER: Einsatzkraft gibt eigene Spesen frei';
exception when insufficient_privilege then null; end $$;
insert into public.stempel (firma_id, personal_id, art) values (:'firma', :'p_berlin', 'kommen');
do $$ begin
  insert into public.stempel (firma_id, personal_id, art, zeit) values (current_setting('test.firma')::uuid, (select id from public.personal limit 1), 'gehen', now() - interval '3 hours');
  raise exception 'FEHLER: Stempelzeit zurückdatiert';
exception when insufficient_privilege then null; end $$;
insert into public.unterschriften (firma_id, personal_id, art, bezug) values (:'firma', :'p_berlin', 'psa', '2026-11');
select pruefe((select count(*) = 0 from public.rechnungen) and (select count(*) = 0 from public.rechnungsvorlagen) and (select count(*) = 0 from public.belege) and (select count(*) = 0 from public.nachweis_freigaben), 'Einsatzkraft sieht keine Rechnungen, Vorlagen, Belege und keine Kundenlinks');
reset role;
set role anon;
select pruefe((select count(*) = 1 from public.nachweis_abrufen('geheim-123')) and (select count(*) = 0 from public.nachweis_abrufen('falsch')), 'Kundenlink funktioniert nur mit dem richtigen Schlüssel');
select pruefe(public.nachweis_bestaetigen('geheim-123', 'Frau Meier', '', false, false) is not null, 'Kunde bestätigt ohne Anmeldung');
select pruefe(public.nachweis_bestaetigen('geheim-123', 'Noch mal', '', false, false) is null, 'Zweite Bestätigung geht nicht');
do $$ begin
  perform 1 from public.nachweis_freigaben;
  raise exception 'FEHLER: anonym lesbar';
exception when insufficient_privilege then null; end $$;
reset role;
-- Idea 40: customer portal (secret link per customer, read and report without login).
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kunde_berlin', 'ENTWURF-p1', '2026-11', current_date, 500) returning id as re_portal \gset
select public.rechnung_ausstellen(:'re_portal');
insert into public.rechnungen (firma_id, kunde_id, nummer, monat, datum, netto) values (:'firma', :'kunde_berlin', 'ENTWURF-p2', '2026-11', current_date, 7);
insert into public.nachweis_freigaben (firma_id, kunde_id, monat, titel, inhalt, token_hash) values (:'firma', :'kunde_berlin', '2026-10', 'Messe Berlin GmbH', '{"zeilen":[{"name":"Protokoll Berlin"}],"summe":{"std":12.5}}', encode(sha256(convert_to('nachweis-portal', 'UTF8')), 'hex'));
insert into public.kunden_portale (firma_id, kunde_id, token_hash, rechnungen_zeigen, berichte_zeigen) values (:'firma', :'kunde_berlin', encode(sha256(convert_to('portal-geheim-1', 'UTF8')), 'hex'), true, true);
select test_als('00000000-0000-0000-0000-0000000000e1');
do $$ begin
  insert into public.kunden_portale (firma_id, kunde_id, token_hash) values (current_setting('test.firma')::uuid, (select id from public.kunden limit 1), 'x');
  raise exception 'FEHLER: Einsatzkraft legt Kundenportal an';
exception when insufficient_privilege then null; end $$;
reset role;
update public.mitglieder set finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
update public.kunden_portale set rechnungen_zeigen = false;
do $$ begin
  update public.kunden_portale set rechnungen_zeigen = true;
  raise exception 'FEHLER: Rechnungen im Portal ohne Finanzfreigabe einschaltbar';
exception when insufficient_privilege then null; end $$;
reset role;
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
update public.kunden_portale set rechnungen_zeigen = true;
set role anon;
select pruefe(public.portal_abrufen('falsch') is null, 'Portal nur mit richtigem Link');
select pruefe((select (d->>'kunde') = 'Messe Berlin GmbH' and jsonb_array_length(d->'rechnungen') = 3 and d::text not like '%ENTWURF%' and (d->'rechnungen'->0->>'nummer') like 'RE-%-0006'
  and jsonb_array_length(d->'nachweise') = 1 and (d->'nachweise'->0->'summe'->>'std') = '12.5' and d::text not like '%Protokoll Berlin%'
  and jsonb_array_length(d->'vorfaelle') = 1 and not (d->'vorfaelle'->0 ? 'text') and (d->'orte'->0->>'scans')::int = 1 from public.portal_abrufen('portal-geheim-1') d),
  'Portal zeigt nur Rechnungen, Summen und Berichte dieses Kunden, keine Namen');
select pruefe(public.portal_melden('portal-geheim-1', 'mangel', 'Mülleimer in Halle 3 nicht geleert', 'Frau Meier'), 'Kunde meldet Mangel ohne Anmeldung');
select pruefe(not public.portal_melden('falsch', 'mangel', 'Test Test', '') and not public.portal_melden('portal-geheim-1', 'quatsch', 'Test Test', ''), 'Melden nur mit gültigem Link und gültiger Art');
do $$ begin
  perform 1 from public.kunden_meldungen;
  raise exception 'FEHLER: Meldungen anonym lesbar';
exception when insufficient_privilege then null; end $$;
reset role;
select pruefe((select count(*) = 1 from public.push_warteschlange where titel = '⚠️ Mangel gemeldet' and user_id = '00000000-0000-0000-0000-00000000000b'), 'Büro bekommt Handy-Nachricht zur Meldung');
do $$ begin for i in 1..12 loop perform public.portal_melden('portal-geheim-1', 'wunsch', 'Wunsch Nummer ' || i, ''); end loop; end $$;
select pruefe((select count(*) = 10 from public.kunden_meldungen), 'Höchstens 10 Meldungen pro Tag');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
update public.kunden_meldungen set erledigt_am = now() where art = 'mangel';
do $$ begin
  update public.kunden_meldungen set text = 'geändert';
  raise exception 'FEHLER: Kundenmeldung inhaltlich änderbar';
exception when insufficient_privilege then null; end $$;
select pruefe((select count(*) = 1 from public.kunden_meldungen where erledigt_am is not null), 'Büro hakt Meldung ab');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.kunden_portale) and (select count(*) = 0 from public.kunden_meldungen), 'Fremde Firma sieht keine Portale und Meldungen');
reset role;
update public.kunden_portale set aktiv = false;
select pruefe(public.portal_abrufen('portal-geheim-1') is null, 'Gesperrter Portal-Link zeigt nichts');
-- DATEV settings in the firm profile: only admins, numbers checked.
insert into public.firmenprofil (firma_id) values (:'firma') on conflict do nothing;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
update public.firmenprofil set datev_berater = '1234567', datev_mandant = '42', datev_skr = '04', lohnarten = '{"stunden":"1000"}' where firma_id = :'firma';
select pruefe((select datev_skr = '04' and lohnarten->>'stunden' = '1000' from public.firmenprofil where firma_id = :'firma'), 'Inhaber trägt DATEV-Daten ein');
do $$ begin
  update public.firmenprofil set datev_berater = '12' where firma_id = current_setting('test.firma')::uuid;
  raise exception 'FEHLER: ungültige Beraternummer gespeichert';
exception when check_violation then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000b');
update public.firmenprofil set datev_mandant = '99' where firma_id = :'firma';
select pruefe((select datev_mandant = '42' from public.firmenprofil where firma_id = :'firma'), 'Bearbeiter ändert DATEV-Daten nicht');
reset role;
-- Tax adviser: reader with finance access reads invoices and receipts, changes nothing; reader without finance sees nothing.
update public.mitglieder set rolle = 'leser', finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) >= 1 from public.rechnungen) and (select count(*) = 1 from public.belege), 'Steuerbüro (Leser mit Finanzfreigabe) liest Rechnungen und Belege');
do $$ begin
  insert into public.belege (firma_id, datum, brutto) values (current_setting('test.firma')::uuid, current_date, 1);
  raise exception 'FEHLER: Leser legt Beleg an';
exception when insufficient_privilege then null; end $$;
delete from public.rechnungen; delete from public.belege;
reset role;
select pruefe((select count(*) >= 2 from public.rechnungen) and (select count(*) = 1 from public.belege), 'Leser löscht nichts');
-- Rechtsprüfung D1: the tax adviser keeps names for payroll but no certificates, guard book, time-clock events.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) >= 1 from public.personal) and (select count(*) = 0 from public.personal_nachweise) and (select count(*) = 0 from public.wachbuch)
  and (select count(*) = 0 from public.stempel) and (select count(*) = 0 from public.rundgang_scans), 'Steuerbüro sieht Namen, aber keine Nachweise, Wachbuch, Stempel und Rundgänge');
reset role;
-- Rechtsprüfung S5: receipts are cancelled with a reason, never deleted.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
do $$ begin
  delete from public.belege;
  raise exception 'FEHLER: Beleg gelöscht';
exception when insufficient_privilege then null; end $$;
select pruefe(public.beleg_stornieren((select id from public.belege limit 1), 'doppelt erfasst'), 'Beleg mit Grund storniert');
select pruefe((select storniert_am is not null and storno_grund = 'doppelt erfasst' from public.belege limit 1), 'Stornierter Beleg bleibt mit Grund erhalten');
reset role;
update public.mitglieder set finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 0 from public.rechnungen) and (select count(*) = 0 from public.belege), 'Leser ohne Finanzfreigabe sieht keine Rechnungen und Belege');
reset role;
update public.mitglieder set rolle = 'bearbeiter', finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
-- Idea 26: job exchange between firms (switched off in the web app until the terms are checked).
reset role;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000f1', 'partner@boerse.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000f1');
select public.firma_anlegen('Selbst GmbH') as selbst \gset
select set_config('test.selbst', :'selbst', false);
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.boerse_auftraege (firma_id, titel, gewerk, plz, ort) values (:'firma', 'Glasreinigung Bürohaus', 'Reinigung', '10115', 'Berlin') returning id as job \gset
select set_config('test.job', :'job', false);
do $$ begin
  insert into public.boerse_interessen (auftrag_id, firma_id) values (current_setting('test.job')::uuid, current_setting('test.firma')::uuid);
  raise exception 'FEHLER: Interesse am eigenen Auftrag';
exception when insufficient_privilege then null; end $$;
do $$ begin
  insert into public.boerse_auftraege (firma_id, titel, ablauf) values (current_setting('test.firma')::uuid, 'Zu lang', current_date + 400);
  raise exception 'FEHLER: Börsen-Auftrag länger als 90 Tage';
exception when insufficient_privilege then null; end $$;
select test_als('00000000-0000-0000-0000-0000000000f1');
select pruefe((select count(*) = 1 from public.boerse_auftraege) and (select name = 'Perlease GmbH' from public.boerse_firmennamen(array[current_setting('test.firma')::uuid])), 'Andere Firma sieht offenen Auftrag mit Firmennamen');
select pruefe((select count(*) = 0 from public.firmen where id = :'firma'), 'Firmendaten selbst bleiben unsichtbar');
insert into public.boerse_interessen (auftrag_id, firma_id, nachricht) values (:'job', :'selbst', 'Wir haben freie Kapazität') returning id as interesse \gset
select pruefe((select count(*) = 0 from public.boerse_kontakt(:'interesse')), 'Kein Kontakt vor der Annahme');
update public.boerse_interessen set status = 'angenommen' where id = :'interesse';
select pruefe((select status = 'offen' from public.boerse_interessen where id = :'interesse'), 'Interessent nimmt sich nicht selbst an');
do $$ begin
  update public.boerse_auftraege set titel = 'gekapert';
  if found then raise exception 'FEHLER: fremder Börsen-Auftrag änderbar'; end if;
end $$;
insert into public.boerse_meldungen (auftrag_id, grund) values (:'job', 'Verdacht auf Scheinselbstständigkeit');
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select count(*) = 1 from public.boerse_interessen) and (select name = 'Selbst GmbH' from public.boerse_firmennamen(array[current_setting('test.selbst')::uuid])), 'Auftraggeber sieht Interesse und Firmennamen');
do $$ begin
  perform 1 from public.boerse_meldungen;
  raise exception 'FEHLER: Börsen-Meldungen für Firmen lesbar';
exception when insufficient_privilege then null; end $$;
update public.boerse_interessen set status = 'angenommen' where id = :'interesse';
select pruefe((select firma = 'Selbst GmbH' from public.boerse_kontakt(:'interesse')), 'Nach Annahme: Kontakt des Interessenten');
select test_als('00000000-0000-0000-0000-0000000000f1');
select pruefe((select firma = 'Perlease GmbH' from public.boerse_kontakt(:'interesse')), 'Nach Annahme: Kontakt des Auftraggebers');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.boerse_auftraege) and (select count(*) = 0 from public.boerse_firmennamen(array[current_setting('test.firma')::uuid])) and (select count(*) = 0 from public.boerse_kontakt(current_setting('test.job')::uuid)), 'Ohne Firma: keine Börse');
reset role;
select pruefe((select count(*) = 1 from public.push_warteschlange where titel = '🤝 Interesse an deinem Auftrag' and user_id = '00000000-0000-0000-0000-00000000000a'), 'Auftraggeber bekommt Handy-Nachricht zum Interesse');
-- Idea 41: wages per person and cost factors only with finance access.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
insert into public.personal_loehne (personal_id, firma_id, stundenlohn) values (:'p_berlin', :'firma', 16.5);
insert into public.nachkalkulation_werte (firma_id, lohn) values (:'firma', 15.5);
do $$ begin
  insert into public.personal_loehne (personal_id, firma_id, stundenlohn) values (current_setting('test.p_hh')::uuid, current_setting('test.firma')::uuid, 20);
  raise exception 'FEHLER: Lohn für Person am fremden Standort';
exception when insufficient_privilege then null; end $$;
select pruefe((select count(*) = 1 from public.personal_loehne) and (select count(*) = 1 from public.nachkalkulation_werte), 'Finanzfreigabe: Lohn und Kostenwerte gespeichert');
reset role;
update public.mitglieder set finanzen = false where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select count(*) = 0 from public.personal_loehne) and (select count(*) = 0 from public.nachkalkulation_werte), 'Ohne Finanzfreigabe keine Löhne');
select test_als('00000000-0000-0000-0000-0000000000e1');
select pruefe((select count(*) = 0 from public.personal_loehne), 'Einsatzkraft sieht keine Löhne, auch nicht den eigenen');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.personal_loehne) and (select count(*) = 0 from public.nachkalkulation_werte), 'Fremde sehen keine Löhne');
reset role;
update public.mitglieder set finanzen = true where user_id = '00000000-0000-0000-0000-00000000000b';
-- Link invitation without e-mail links the personnel record.
update public.personal set user_id = null where id = :'p_hamburg';
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000e2', 'neu.kraft@perlease.test');
insert into public.einladungen (firma_id, email, rolle, token_hash, personal_id) values (:'firma', '', 'mitarbeiter', encode(sha256(convert_to('link-abc', 'UTF8')), 'hex'), :'p_hamburg');
insert into public.einladungen (firma_id, email, rolle, token_hash) values (:'firma', '', 'bearbeiter', encode(sha256(convert_to('link-boese', 'UTF8')), 'hex'));
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000e2');
do $$ begin
  perform public.einladung_annehmen('link-boese');
  raise exception 'FEHLER: Link-Einladung ohne Personalakte als Bearbeiter';
exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select pruefe(public.einladung_annehmen('link-abc') = current_setting('test.firma')::uuid, 'Link-Einladung angenommen');
select pruefe((select count(*) = 1 and min(vorname) = 'Protokoll' from public.personal), 'Neue Einsatzkraft ist mit ihrer Personalakte verknüpft');
reset role;
select pruefe((select rolle = 'mitarbeiter' from public.mitglieder where user_id = '00000000-0000-0000-0000-0000000000e2'), 'Link-Einladung gibt nur die Rolle Einsatzkraft');
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-0000000000e2';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.rechnungen) and (select count(*) = 0 from public.rechnungsvorlagen) and (select count(*) = 0 from public.belege) and (select count(*) = 0 from public.spesen) and (select count(*) = 0 from public.stempel) and (select count(*) = 0 from public.nachweis_freigaben), 'Fremde Firma sieht nichts davon');
reset role;
update public.mitglieder set aktiv = false, finanzen = false where user_id in ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-0000000000e1');
select set_config('test.uid', '', false);

-- Operator: look up and delete a customer login (only the operator; own login and last owner protected).
reset role;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000b1', 'kontakt@wpdigitalranger.com'), ('00000000-0000-0000-0000-0000000000b2', 'kunde@weg.test'), ('00000000-0000-0000-0000-0000000000b3', 'kollege@weg.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b2');
select public.firma_anlegen('Weg GmbH') as wegfirma \gset
insert into public.vorgaenge (firma_id, titel) values (:'wegfirma', 'Wird gelöscht');
select public.firma_anlegen('Team Weg GmbH') as teamweg \gset
reset role;
insert into public.mitglieder (firma_id, user_id, rolle, anzeigename) values (:'teamweg', '00000000-0000-0000-0000-0000000000b3', 'bearbeiter', 'Kollege');
set role authenticated;
do $$ begin perform public.betreiber_konto_suchen('kunde@weg.test'); raise exception 'FEHLER: Nicht-Betreiber darf suchen'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin perform public.betreiber_konto_loeschen('kollege@weg.test', true); raise exception 'FEHLER: Kunde darf andere löschen'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select set_config('test.wegfirma', :'wegfirma', false);
do $$ begin perform public.betreiber_firmen(); raise exception 'FEHLER: Kunde sieht alle Firmen'; exception when insufficient_privilege then null; end $$;
do $$ begin perform public.betreiber_betrieb(); raise exception 'FEHLER: Kunde sieht den Betriebszustand'; exception when insufficient_privilege then null; end $$;
do $$ begin perform public.betreiber_ki_budget(current_setting('test.wegfirma')::uuid, null); raise exception 'FEHLER: Kunde hebt eigenes KI-Limit auf'; exception when insufficient_privilege then null; end $$;
do $$ begin perform public.betreiber_paket(current_setting('test.wegfirma')::uuid, 'pro'); raise exception 'FEHLER: Kunde setzt eigenen Plan'; exception when insufficient_privilege then null; end $$;
do $$ begin update public.firmen set ki_budget_usd = 100 where id = current_setting('test.wegfirma')::uuid; raise exception 'FEHLER: Kunde ändert KI-Limit direkt'; exception when insufficient_privilege then null; end $$;
do $$ begin update public.firmen set paket = 'pro' where id = current_setting('test.wegfirma')::uuid; raise exception 'FEHLER: Kunde ändert Plan direkt'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin update public.firmen set stripe_abo = 'sub_selbstgemacht1' where id = current_setting('test.wegfirma')::uuid; raise exception 'FEHLER: Kunde ändert Abo-Felder direkt'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin perform jarvis_intern.stripe_ereignis('evt_kunde123456', 'x', current_setting('test.wegfirma')::uuid, 'pro', null, null, 'active', null, null, null); raise exception 'FEHLER: Kunde ruft Stripe-Funktion auf'; exception when insufficient_privilege then null; end $$;
select test_als('00000000-0000-0000-0000-0000000000b1');
select pruefe(public.ist_betreiber(), 'Betreiber erkannt');
select pruefe((select count(*) = 2 from public.betreiber_konto_suchen('KUNDE@weg.test')), 'Betreiber findet beide Firmen des Kunden');
select pruefe((select inhaber = 'kunde@weg.test' and mitglieder = 1 and ki_budget_usd = 0 and paket = 'kostenlos' from public.betreiber_firmen() where id = :'wegfirma'), 'Betreiber sieht Firma mit Inhaber, Mitgliedern, Plan und KI-Limit');
select pruefe((select count(*) >= 3 from public.betreiber_firmen()), 'Betreiber sieht auch fremde Firmen');
select pruefe((select b ? 'katalog_neueste' and b ? 'quelle' and (b->>'firmen')::int >= 3 and (b->>'datenbank_bytes')::bigint > 0 and (b->>'fehler_48h')::int >= 0 from public.betreiber_betrieb() b), 'Betreiber sieht den Betriebszustand');
select public.betreiber_ki_budget(:'wegfirma', null);
select pruefe((select ki_budget_usd is null from public.betreiber_firmen() where id = :'wegfirma'), 'Betreiber hebt KI-Limit auf (fremde Firma)');
select public.betreiber_ki_budget(:'wegfirma', 5.50);
select pruefe((select ki_budget_usd = 5.50 from public.betreiber_firmen() where id = :'wegfirma'), 'Betreiber setzt Probe-Kontingent');
do $$ begin perform public.betreiber_ki_budget(current_setting('test.wegfirma')::uuid, -1); raise exception 'FEHLER: negatives KI-Limit'; exception when others then if sqlerrm not like '%UNGUELTIG%' then raise; end if; end $$;
do $$ begin perform public.betreiber_ki_budget(gen_random_uuid(), 0); raise exception 'FEHLER: unbekannte Firma'; exception when others then if sqlerrm not like '%NICHT_GEFUNDEN%' then raise; end if; end $$;
select public.betreiber_paket(:'wegfirma', 'pro');
select pruefe((select paket = 'pro' from public.betreiber_firmen() where id = :'wegfirma'), 'Betreiber setzt Plan');
do $$ begin perform public.betreiber_paket(current_setting('test.wegfirma')::uuid, 'gold'); raise exception 'FEHLER: unbekannter Plan'; exception when others then if sqlerrm not like '%UNGUELTIG%' then raise; end if; end $$;
-- Stripe-Webhook (ohne Nutzersitzung): Abo aktiv → Plan, doppelte Meldung wird ignoriert, Kündigung → kostenlos.
reset role;
select set_config('test.uid', '', false);
select pruefe(jarvis_intern.stripe_ereignis('evt_test0000001', 'checkout.session.completed', :'wegfirma', 'basis', 'cus_test000001', 'sub_test000001', 'active', '2026-12-07', 'monat', false), 'Stripe: Abo angelegt');
select pruefe((select paket = 'basis' and stripe_kunde = 'cus_test000001' and stripe_abo = 'sub_test000001' and abo_status = 'active' and abo_zahlweise = 'monat' from public.firmen where id = :'wegfirma'), 'Stripe: Plan und Abo gespeichert');
select pruefe(not jarvis_intern.stripe_ereignis('evt_test0000001', 'checkout.session.completed', :'wegfirma', 'business', null, null, null, null, null, null), 'Stripe: gleiche Meldung nur einmal');
select pruefe((select paket = 'basis' from public.firmen where id = :'wegfirma'), 'Stripe: doppelte Meldung ändert nichts');
select pruefe(jarvis_intern.stripe_ereignis('evt_test0000002', 'customer.subscription.deleted', :'wegfirma', 'kostenlos', null, null, 'canceled', null, null, false), 'Stripe: Kündigung');
select pruefe((select paket = 'kostenlos' and stripe_abo is null and stripe_kunde = 'cus_test000001' and abo_status = 'canceled' from public.firmen where id = :'wegfirma'), 'Stripe: nach Kündigung kostenlos, Kunde bleibt');
select pruefe(jarvis_intern.stripe_ereignis('evt_test0000003', 'x', gen_random_uuid(), 'pro', null, null, 'active', null, null, null), 'Stripe: unbekannte Firma wird nur vermerkt');
select test_als('00000000-0000-0000-0000-0000000000b1');
set role authenticated;
-- Operator invoices to customers: tax number required, gapless numbers, frozen, cancellation instead of change.
do $$ begin perform public.betreiber_rechnung_anlegen(current_setting('test.wegfirma')::uuid, '[{"text":"Pro","menge":1,"preis":149}]', 'November 2026', '{"steuernummer":""}'); raise exception 'FEHLER: Rechnung ohne Steuernummer'; exception when others then if sqlerrm not like '%STEUERNUMMER_FEHLT%' then raise; end if; end $$;
do $$ begin perform public.betreiber_rechnung_anlegen(current_setting('test.wegfirma')::uuid, '[{"text":"Pro","menge":1,"preis":149}]', 'November 2026', '{"steuernummer":"202/123/45678"}'); raise exception 'FEHLER: Rechnung ohne Anschrift'; exception when others then if sqlerrm not like '%ANSCHRIFT_FEHLT%' then raise; end if; end $$;
do $$ begin perform public.betreiber_rechnung_anlegen(current_setting('test.wegfirma')::uuid, '[{"text":"","menge":1,"preis":149}]', 'November 2026', '{"steuernummer":"202/123/45678"}'); raise exception 'FEHLER: leere Position'; exception when others then if sqlerrm not like '%POSITION_UNGUELTIG%' then raise; end if; end $$;
reset role;
update public.firmen set strasse = 'Weg 1', plz = '12345', ort = 'Wegstadt' where id = :'wegfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b1');
select public.betreiber_rechnung_anlegen(:'wegfirma', '[{"text":"Crewtender Pro","menge":1,"preis":149},{"text":"Zusatzpaket","menge":2,"preis":15.004}]', 'November 2026', '{"firma":"WP Digital Ranger","steuernummer":"202/123/45678","kleinunternehmer":true}') as re1 \gset
select pruefe((:'re1'::jsonb->>'nummer') = 'CT-' || extract(year from now())::text || '-0001', 'Erste Kundenrechnung hat Nummer CT-Jahr-0001');
select public.betreiber_rechnung((:'re1'::jsonb->>'id')::uuid) as r1 \gset
select pruefe((:'r1'::jsonb->>'summe')::numeric = 179.00 and (:'r1'::jsonb->'empfaenger'->>'firma') = 'Weg GmbH' and (:'r1'::jsonb->'empfaenger'->>'strasse') = 'Weg 1' and (:'r1'::jsonb->'empfaenger'->>'inhaber') = 'kunde@weg.test', 'Rechnung rechnet Summe und friert Empfänger ein');
select (public.betreiber_rechnung_stornieren((:'re1'::jsonb->>'id')::uuid))->>'id' as st1 \gset
select pruefe((select (x->>'summe')::numeric = -179.00 and x->>'nummer' like '%-0002' and x->>'hinweis' like 'Stornorechnung zu CT-%' and (x->>'storno_von')::uuid = (:'re1'::jsonb->>'id')::uuid from public.betreiber_rechnung(:'st1') x), 'Storno mit eigener Nummer, negativem Betrag und Bezug');
select pruefe((public.betreiber_rechnung((:'re1'::jsonb->>'id')::uuid)->>'storniert_durch')::uuid = :'st1', 'Original zeigt auf das Storno');
reset role;
insert into public.firmenprofil (firma_id, land) values (:'wegfirma', 'AT') on conflict (firma_id) do update set land = 'AT';
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b1');
do $$ begin perform public.betreiber_rechnung_anlegen(current_setting('test.wegfirma')::uuid, '[{"text":"Pro","menge":1,"preis":149}]', 'November 2026', '{"steuernummer":"202/123/45678"}'); raise exception 'FEHLER: Auslandsrechnung ohne USt-IdNr'; exception when others then if sqlerrm not like '%AUSLAND%' then raise; end if; end $$;
reset role;
update public.firmenprofil set land = 'DE' where firma_id = :'wegfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b1');
do $$ begin perform public.betreiber_rechnung_stornieren((select (x->>'id')::uuid from public.betreiber_rechnungen_liste() x where x->>'nummer' like '%-0001')); raise exception 'FEHLER: doppelt storniert'; exception when others then if sqlerrm not like '%SCHON_STORNIERT%' then raise; end if; end $$;
select pruefe((select count(*) = 2 from public.betreiber_rechnungen_liste()), 'Betreiber sieht seine Kundenrechnungen');
select test_als('00000000-0000-0000-0000-0000000000b2');
do $$ begin perform public.betreiber_rechnungen_liste(); raise exception 'FEHLER: Kunde sieht Betreiber-Rechnungen'; exception when insufficient_privilege then null; end $$;
do $$ begin perform public.betreiber_rechnung_anlegen(current_setting('test.wegfirma')::uuid, '[{"text":"x","menge":1,"preis":1}]', 'x', '{"steuernummer":"1"}'); raise exception 'FEHLER: Kunde schreibt Rechnung'; exception when insufficient_privilege then null; end $$;
do $$ begin perform 1 from jarvis_intern.betreiber_rechnungen; raise exception 'FEHLER: Tabelle direkt lesbar'; exception when insufficient_privilege then null; end $$;
reset role;
do $$ begin update jarvis_intern.betreiber_rechnungen set summe = 1; raise exception 'FEHLER: Rechnung geändert'; exception when insufficient_privilege then null; end $$;
do $$ begin delete from jarvis_intern.betreiber_rechnungen; raise exception 'FEHLER: Rechnung gelöscht'; exception when insufficient_privilege then null; end $$;
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b1');
do $$ begin perform public.betreiber_konto_loeschen('kontakt@wpdigitalranger.com', true); raise exception 'FEHLER: eigenes Konto löschbar'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin perform public.betreiber_konto_loeschen('kunde@weg.test', false); raise exception 'FEHLER: letzter Inhaber ohne Firmenlöschung'; exception when others then if sqlerrm not like '%LETZTER_INHABER%' then raise; end if; end $$;
select public.betreiber_konto_loeschen('kunde@weg.test', true) as erg \gset
reset role;
select pruefe((select count(*) >= 3 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000b1' and (titel like '🆕%' or titel like '🏢%')), 'Betreiber bekommt Handy-Nachricht bei neuer Anmeldung und neuer Firma');
select pruefe(not exists (select 1 from public.push_warteschlange where user_id <> '00000000-0000-0000-0000-0000000000b1' and titel like '🆕%'), 'Nur der Betreiber bekommt Anmelde-Nachrichten');
set role authenticated;
select test_als('00000000-0000-0000-0000-0000000000b1');
reset role;
select pruefe(not exists (select 1 from auth.users where email = 'kunde@weg.test') and not exists (select 1 from public.firmen where id in (:'wegfirma', :'teamweg')) and exists (select 1 from auth.users where email = 'kollege@weg.test'), 'Betreiber löscht Kunde samt eigener Firmen, Kollege bleibt');
select pruefe((select count(*) = 2 from jarvis_intern.betreiber_rechnungen where firma_id is null and empfaenger->>'firma' = 'Weg GmbH'), 'Kundenrechnungen bleiben nach Löschung der Firma erhalten');
select pruefe((:'erg'::jsonb->'vorgaenge') ? '' is false and jsonb_array_length(:'erg'::jsonb->'firmen') = 2 and jsonb_array_length(:'erg'::jsonb->'vorgaenge') = 1, 'Rückgabe nennt Firmen und Ausschreibungen für das Aufräumen der Dateien');
-- Trade pages: public counts without login, only catalogue data.
reset role;
insert into public.vergabekatalog (id, quelle, quelle_id, version, quell_datum, titel, link, auftraggeber, auftraggeber_id, cpv, frist, status)
  values ('test:g1', 'bks', 'g1', '1', now() - interval '2 days', 'Elektroinstallation Schule', 'https://x.test', 'Stadt X', 'a', array['45311000'], now() + interval '10 days', 'offen'),
         ('test:g2', 'bks', 'g2', '1', now() - interval '40 days', 'Elektro alt', 'https://x.test', 'Stadt X', 'a', array['45311000'], now() - interval '1 day', 'offen');
set role anon;
select pruefe(public.gewerk_statistik(array['45311']) is null, 'Vor der Berechnung noch keine Zahlen (Seite zeigt dann keine)');
do $$ begin perform jarvis_intern.gewerk_aktualisieren(); raise exception 'FEHLER: anon darf Zahlen berechnen'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe(jarvis_intern.gewerk_aktualisieren() >= 11, 'Hintergrundberechnung für alle Gewerke');
set role anon;
select pruefe((select (public.gewerk_statistik(array['45311'])->>'monat')::int = 1 and (public.gewerk_statistik(array['45311'])->>'offen')::int = 1), 'Gewerk-Zahlen ohne Anmeldung, nur letzte 30 Tage');
select pruefe(public.gewerk_statistik(array['45311'])->'beispiele'->0->>'titel' = 'Elektroinstallation Schule', 'Beispiele mit offener Frist');
select pruefe(public.gewerk_statistik(array['x%; drop']) ->> 'monat' = '0', 'Ungültige Präfixe liefern nichts');
reset role;
delete from public.vergabekatalog where id like 'test:g%';

-- French trade pages: BOAMP stock is internal, the numbers are public and come from the same background cache.
reset role;
insert into jarvis_intern.boamp_avis (idweb, publication, titel, acheteur, departements, cpv, limite, link) values
  ('26-1', current_date - 1, 'Nettoyage des locaux de la mairie', 'Ville de Lyon', '{69}', '{90911200}', now() + interval '12 days', 'https://www.boamp.fr/pages/avis/?q=idweb:26-1'),
  ('26-2', current_date - 3, 'Nettoyage clos', 'Ville de Lyon', '{69}', '{90910000}', now() - interval '1 day', 'https://www.boamp.fr/pages/avis/?q=idweb:26-2'),
  ('26-3', current_date - 45, 'Nettoyage ancien', 'Ville de Lyon', '{69}', '{90910000}', null, 'https://www.boamp.fr/pages/avis/?q=idweb:26-3'),
  ('26-4', current_date - 1, 'Gardiennage', 'CHU', '{75}', '{79713000}', null, 'https://www.boamp.fr/pages/avis/?q=idweb:26-4');
set role anon;
do $$ begin perform 1 from jarvis_intern.boamp_avis; raise exception 'FEHLER: anon liest BOAMP-Bestand'; exception when insufficient_privilege then null; end $$;
select pruefe(coalesce((public.metier_statistik(array['9091','90919'])->>'monat')::int, 0) = 0, 'Neue Bekanntmachungen erst nach der Hintergrundberechnung sichtbar');
set role authenticated;
do $$ begin insert into jarvis_intern.boamp_avis (idweb, publication, titel, link) values ('x', current_date, 'x', 'https://x'); raise exception 'FEHLER: authenticated schreibt BOAMP-Bestand'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe(jarvis_intern.gewerk_aktualisieren() >= 21, 'Hintergrundberechnung deutsch und französisch');
set role anon;
select pruefe((public.metier_statistik(array['9091','90919'])->>'monat')::int = 2 and (public.metier_statistik(array['9091','90919'])->>'offen')::int = 1, 'Französische Zahlen: 30 Tage, offen nach Frist');
select pruefe(public.metier_statistik(array['9091','90919'])->'beispiele'->0->>'ort' = 'Département 69', 'Beispiel mit Département');
select pruefe((public.metier_statistik(array['7971'])->>'offen')::int = 1, 'Ohne Frist gilt als offen');
select pruefe(public.metier_statistik(array['x%; drop'])->>'monat' = '0', 'Ungültige Präfixe liefern nichts (fr)');
select pruefe(public.gewerk_statistik(array['9091','90919']) is null, 'Deutsche Abfrage sieht die französischen Zahlen nicht');
reset role;
delete from jarvis_intern.boamp_avis;

-- Polish and Spanish trade pages: stock internal, numbers public per country from the background cache.
insert into jarvis_intern.ausland_avis (land, id, publication, titel, auftraggeber, region, cpv, frist, link) values
  ('pl', 'bzp-1', current_date - 1, 'Sprzątanie urzędu', 'Gmina Kraków', 'woj. małopolskie', '{90911200}', now() + interval '9 days', 'https://ezamowienia.gov.pl/mp-client/search/list/ocds-148610-1'),
  ('pl', 'bzp-2', current_date - 2, 'Sprzątanie szkoły', 'Gmina Kraków', 'woj. małopolskie', '{90910000}', now() - interval '1 day', 'https://ezamowienia.gov.pl/x'),
  ('es', 'cat-1', current_date - 1, 'Neteja escola', 'Ajuntament de Girona', 'Girona', '{90911200}', null, 'https://contractaciopublica.cat/ca/detall-publicacio/1'),
  ('it', 'anac-1', current_date - 1, 'Servizio di pulizia', 'Comune di Milano', 'ITC4', '{90911200}', now() + interval '5 days', 'https://pubblicitalegale.anticorruzione.it/bandi/1');
set role anon;
do $$ begin perform 1 from jarvis_intern.ausland_avis; raise exception 'FEHLER: anon liest Auslandsbestand'; exception when insufficient_privilege then null; end $$;
set role authenticated;
do $$ begin insert into jarvis_intern.ausland_avis (land, id, publication, titel, link) values ('pl', 'x', current_date, 'x', 'https://x'); raise exception 'FEHLER: authenticated schreibt Auslandsbestand'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe(jarvis_intern.gewerk_aktualisieren() >= 51, 'Hintergrundberechnung für alle Länder');
set role anon;
select pruefe((public.land_statistik('it', array['9091','90919'])->>'offen')::int = 1, 'Italienische Zahlen');
reset role;
set role anon;
select pruefe((public.land_statistik('pl', array['9091','90919'])->>'monat')::int = 2 and (public.land_statistik('pl', array['9091','90919'])->>'offen')::int = 1, 'Polnische Zahlen: 30 Tage, offen nach Frist');
select pruefe(public.land_statistik('pl', array['9091','90919'])->'beispiele'->0->>'ort' = 'woj. małopolskie', 'Beispiel mit Woiwodschaft');
select pruefe((public.land_statistik('es', array['9091','90919'])->>'monat')::int = 1, 'Spanische Zahlen getrennt von Polen');
select pruefe(public.land_statistik('de', array['9091'])->>'monat' = '0', 'Nur pl und es');
select pruefe(public.land_statistik('pl', array['x%; drop'])->>'monat' = '0', 'Ungültige Präfixe liefern nichts (pl)');
reset role;
delete from jarvis_intern.ausland_avis;

-- Error alarm: callable without login, limited, goes to the operator only; budget warning at 80 %.
reset role;
delete from public.push_warteschlange;
set role anon;
select pruefe(public.fehler_melden('app', 'Test: Seite /x antwortet mit 500'), 'Fehler wird gemeldet (auch ohne Anmeldung)');
select pruefe(not public.fehler_melden('app', 'Test: Seite /x antwortet mit 500'), 'Gleicher Fehler nicht doppelt innerhalb von 30 Minuten');
do $$ begin perform 1 from jarvis_intern.fehler_meldungen; raise exception 'FEHLER: Fehlerliste lesbar'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe((select count(*) = 1 from public.push_warteschlange where user_id = '00000000-0000-0000-0000-0000000000b1' and titel = '⚠️ Jarvis: Fehler in der App'), 'Fehlermeldung geht nur an den Betreiber');
insert into jarvis_katalog.ki_budget (monat, reserviert, limit_usd) values ('2030-01-01', 15, 20);
update jarvis_katalog.ki_budget set reserviert = 16.5 where monat = '2030-01-01';
update jarvis_katalog.ki_budget set reserviert = 17 where monat = '2030-01-01';
select pruefe((select count(*) = 1 from public.push_warteschlange where titel = '⚠️ Jarvis: KI-Budget'), 'Budget-Warnung bei 80 % genau einmal');
delete from jarvis_katalog.ki_budget where monat = '2030-01-01';
select set_config('test.uid', '', false);

-- US bidder profile: admins maintain it, the office team reads it, other firms see nothing; format checks.
reset role;
update public.mitglieder set aktiv = true where user_id = '00000000-0000-0000-0000-00000000000b';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
insert into public.us_bieterprofil (firma_id, uei, cage, sam_gueltig_bis, naics, klein_naics, zertifikate) values (:'firma', 'ABCDEF123456', '1A2B3', '2027-05-01', '{561720,561730}', '{561720}', '{wosb}');
select pruefe((select count(*) = 1 from public.us_bieterprofil), 'Inhaber pflegt das US-Bieterprofil');
do $$ begin
  update public.us_bieterprofil set zertifikate = '{erfunden}';
  raise exception 'FEHLER: unbekanntes Zertifikat';
exception when check_violation then null; end $$;
do $$ begin
  update public.us_bieterprofil set uei = 'zu-kurz';
  raise exception 'FEHLER: ungültige UEI';
exception when check_violation then null; end $$;
select test_als('00000000-0000-0000-0000-00000000000b');
select pruefe((select uei = 'ABCDEF123456' from public.us_bieterprofil), 'Bearbeiter sieht das US-Bieterprofil');
update public.us_bieterprofil set uei = 'ZZZZZZ999999';
select pruefe((select uei = 'ABCDEF123456' from public.us_bieterprofil), 'Bearbeiter ändert das US-Bieterprofil nicht');
select test_als('00000000-0000-0000-0000-00000000000c');
select pruefe((select count(*) = 0 from public.us_bieterprofil), 'Fremde Firma sieht kein US-Bieterprofil');
reset role;
update public.mitglieder set aktiv = false where user_id = '00000000-0000-0000-0000-00000000000b';
select set_config('test.uid', '', false);

-- D13 / Data Act: full export only for owners/admins, no tokens, only the own firm.
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
select pruefe((select (public.firmendaten_export(current_setting('test.firma')::uuid)) ? 'personal'), 'Inhaber exportiert alle Firmendaten');
select pruefe(not ((public.firmendaten_export(current_setting('test.firma')::uuid)) ? 'kunden_portale'), 'Export enthält keine Portal-Tokens');
select test_als('00000000-0000-0000-0000-00000000000c');
do $$ begin
  perform public.firmendaten_export(current_setting('test.firma')::uuid);
  raise exception 'FEHLER: fremde Firma exportiert';
exception when insufficient_privilege then null; end $$;
reset role;

-- Deleting a login: a firm with only this person disappears with it; a firm with other members stays.
reset role;
select id as neufirma2 from public.firmen where name='Neu GmbH' \gset
-- Rechtsprüfung A2: a person with time-clock events younger than 2 years cannot be deleted (§ 17 MiLoG).
select set_config('test.p_berlin_id', :'p_berlin', false);
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000000a');
do $$ begin
  delete from public.personal where id = current_setting('test.p_berlin_id')::uuid;
  raise exception 'FEHLER: Person mit Stempelzeiten gelöscht';
exception when insufficient_privilege then null; end $$;
reset role;
select pruefe(exists (select 1 from public.personal where id = :'p_berlin'), 'Person mit aufbewahrungspflichtigen Zeiten bleibt erhalten');
delete from auth.users where id='00000000-0000-0000-0000-0000000000d1';
select pruefe(not exists (select 1 from public.firmen where id=:'neufirma2'), 'Kontolöschung entfernt Firma ohne weitere Mitglieder');
delete from auth.users where id='00000000-0000-0000-0000-00000000000a';
select pruefe(exists (select 1 from public.firmen where id=:'firma') and not exists (select 1 from public.mitglieder where user_id='00000000-0000-0000-0000-00000000000a'), 'Kontolöschung des letzten Inhabers klappt, Firma mit Team bleibt');
-- Rechtsprüfung D7: deletion periods count from the end of the calendar year; younger rows stay.
reset role;
select count(*) as stempel_vorher from public.stempel \gset
select pruefe(:stempel_vorher > 0, 'Testdaten enthalten Stempelzeiten');
select pruefe((select count(*) = 0 from jarvis_intern.loeschfristen() where geloescht > 0), 'Löschfristen löschen keine aktuellen Daten');
select pruefe((select count(*) from public.stempel) = :stempel_vorher, 'Aktuelle Stempelzeiten bleiben');
select pruefe((select sum(geloescht) >= 0 from jarvis_intern.loeschfristen((current_date + interval '5 years')::date)), 'Löschfristen laufen in der Zukunft durch');
select pruefe((select count(*) = 0 from public.stempel), 'Stempelzeiten nach Ablauf gelöscht');
select pruefe((select count(*) = 0 from public.kunden_portale where aktiv), 'Abgelaufene Kundenportal-Links abgeschaltet');
-- A2: staff who left more than 6 full calendar years ago are deleted, files onto the R2 deletion list.
insert into public.personal (firma_id, vorname, austritt_am) values (:'firma', 'Ehemalig', current_date - interval '9 years') returning id as p_alt \gset
insert into public.personal (firma_id, vorname, austritt_am) values (:'firma', 'Kürzlich', current_date - interval '1 year') returning id as p_neu \gset
select pruefe((select count(*) = 1 from jarvis_intern.loeschfristen() where tabelle like 'personal%' and geloescht = 1), 'Ausgeschiedene Person nach Ablauf der Frist gelöscht');
select pruefe(not exists (select 1 from public.personal where id = :'p_alt') and exists (select 1 from public.personal where id = :'p_neu'), 'Nur die alte Person, die kürzlich ausgeschiedene bleibt');
select pruefe(exists (select 1 from jarvis_intern.r2_loeschen where schluessel like 'personal-fotos/%' || :'p_alt'), 'Foto der Person steht auf der Löschliste');
set role authenticated;
do $$ begin
  perform jarvis_intern.loeschfristen();
  raise exception 'FEHLER: Nutzer darf Löschfristen auslösen';
exception when insufficient_privilege then null; end $$;
reset role;

-- Plan-Grenzen (07.11.2026): Probe, Free, Basis, test; nichts wird gelöscht, nur Neues gebremst.
reset role;
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000aa01', 'plan@grenze.test'), ('00000000-0000-0000-0000-00000000aa02', 'zwei@grenze.test'),
  ('00000000-0000-0000-0000-00000000aa03', 'drei@grenze.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select public.firma_anlegen('Grenze GmbH') as gfirma \gset
select set_config('test.gfirma', :'gfirma', false);
select pruefe((select probe_bis > now() + interval '29 days' from public.firmen where id = :'gfirma'), 'Neue Firma: 30 Tage Probe');
select pruefe(public.plan_stand(:'gfirma')->>'plan' = 'probe' and (public.plan_stand(:'gfirma')->'grenzen'->>'steckbriefe')::int = 10, 'Probe: Pro-Umfang, 10 Steckbriefe');
do $$ begin update public.firmen set probe_bis = now() + interval '1 year' where id = current_setting('test.gfirma')::uuid; raise exception 'FEHLER: Kunde verlängert Probe'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
reset role;
select set_config('test.uid', '', false);
update public.firmen set probe_bis = now() - interval '1 day' where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe(public.plan_stand(:'gfirma')->>'plan' = 'kostenlos', 'Nach der Probe: Free');
select pruefe(public.steckbrief_buchen(:'gfirma') = 'plan', 'Free: keine Steckbriefe aus Unterlagen');
insert into public.bereiche (firma_id, name, art) values (:'gfirma', 'Aachen', 'standort');
do $$ begin insert into public.bereiche (firma_id, name, art) values (current_setting('test.gfirma')::uuid, 'Köln', 'standort'); raise exception 'FEHLER: Free legt 2. Standort an'; exception when others then if sqlerrm not like 'Plan-Grenze%' then raise; end if; end $$;
insert into public.bereiche (firma_id, name, art) values (:'gfirma', 'Lager', 'team');
select pruefe(true, 'Teams zählen nicht als Standort');
insert into public.einladungen (firma_id, email, rolle, bereich_ids, token_hash) values
  (:'gfirma', 'zwei@grenze.test', 'bearbeiter', '{}', encode(sha256(convert_to('grenze2', 'UTF8')), 'hex')),
  (:'gfirma', 'drei@grenze.test', 'leser', '{}', encode(sha256(convert_to('grenze3', 'UTF8')), 'hex'));
select test_als('00000000-0000-0000-0000-00000000aa02');
do $$ begin perform public.einladung_annehmen('grenze2'); raise exception 'FEHLER: Free bekommt 2. Büro-Nutzer'; exception when others then if sqlerrm not like 'Plan-Grenze%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000aa03');
select pruefe(public.einladung_annehmen('grenze3') = :'gfirma', 'Leser sind in jedem Plan frei');
reset role;
select set_config('test.uid', '', false);
update public.firmen set paket = 'basis' where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa02');
select pruefe(public.einladung_annehmen('grenze2') = :'gfirma', 'Basis: 2. Büro-Nutzer');
select test_als('00000000-0000-0000-0000-00000000aa01');
do $$ begin update public.mitglieder set rolle = 'mitarbeiter' where firma_id = current_setting('test.gfirma')::uuid and user_id = '00000000-0000-0000-0000-00000000aa03'; raise exception 'FEHLER: Basis bekommt Einsatzkraft mit Zugang'; exception when others then if sqlerrm not like 'Plan-Grenze%' then raise; end if; end $$;
insert into public.vorgaenge (firma_id, titel) values (:'gfirma', 'Schule') returning id as gvorgang \gset
select pruefe((select bool_and(public.steckbrief_buchen(:'gfirma') is null) from generate_series(1, 5)), 'Basis: 5 Steckbriefe im Monat');
select pruefe(public.steckbrief_buchen(:'gfirma') = 'grenze', 'Basis: 6. Steckbrief gesperrt');
select pruefe((public.plan_stand(:'gfirma')->'genutzt'->>'steckbriefe')::int = 5 and (public.plan_stand(:'gfirma')->'genutzt'->>'buero')::int = 2, 'Plan-Stand zählt Steckbriefe und Büro-Nutzer');
reset role;
delete from public.steckbrief_nutzung where firma_id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe(public.steckbrief_buchen(:'gfirma', :'gvorgang') is null and public.steckbrief_buchen(:'gfirma', :'gvorgang') is null, 'Nachgereichte Unterlagen');
select pruefe((select count(*) = 1 from public.steckbrief_nutzung where firma_id = :'gfirma'), 'Nachgereichte Unterlagen zählen nicht doppelt');
select test_als('00000000-0000-0000-0000-00000000aa03');
do $$ begin perform public.steckbrief_buchen(current_setting('test.gfirma')::uuid); raise exception 'FEHLER: Leser bucht Steckbrief'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-0000000000c');
do $$ begin perform public.plan_stand(current_setting('test.gfirma')::uuid); raise exception 'FEHLER: Fremder liest Plan-Stand'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
select test_als('00000000-0000-0000-0000-00000000aa01');
insert into public.suchprofile (firma_id, name) values (:'gfirma', 'Haupt');
select public.suchprofil_zusatz(:'gfirma', '[{"name":"a"},{"name":"b"}]');
select pruefe(true, 'Basis: 2 weitere Suchprofile');
do $$ begin perform public.suchprofil_zusatz(current_setting('test.gfirma')::uuid, '[{"name":"a"},{"name":"b"},{"name":"c"}]'); raise exception 'FEHLER: Basis bekommt 4. Suchprofil'; exception when others then if sqlerrm not like 'Plan-Grenze%' then raise; end if; end $$;
reset role;
select set_config('test.uid', '', false);
update public.firmen set paket = 'kostenlos' where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select public.suchprofil_zusatz(:'gfirma', '[{"name":"a2"},{"name":"b"}]');
select public.suchprofil_zusatz(:'gfirma', '[{"name":"a2"}]');
select pruefe((select jsonb_array_length(einstellungen->'zusatzprofile') = 1 from public.suchprofile where firma_id = :'gfirma'), 'Nach Herabstufung: vorhandene Suchprofile bleiben änderbar und löschbar');
do $$ begin perform public.suchprofil_zusatz(current_setting('test.gfirma')::uuid, '[{"name":"a"},{"name":"b"}]'); raise exception 'FEHLER: Free fügt Suchprofil wieder hinzu'; exception when others then if sqlerrm not like 'Plan-Grenze%' then raise; end if; end $$;
select pruefe((select count(*) = 3 from public.mitglieder where firma_id = :'gfirma' and aktiv), 'Herabstufung entfernt niemanden');
reset role;
select set_config('test.uid', '', false);
update public.firmen set paket = 'test' where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
insert into public.bereiche (firma_id, name, art) values (:'gfirma', 'Köln', 'standort'), (:'gfirma', 'Bonn', 'standort');
select pruefe(public.steckbrief_buchen(:'gfirma') is null and public.plan_stand(:'gfirma')->'grenzen'->>'standorte' is null, 'Plan test: unbegrenzt');
reset role;

-- Zusatzkäufe (07.11.2026): weitere Einsatzkräfte nur in Pro/Business, Steckbrief-Pakete nach dem Monatskontingent.
reset role;
select set_config('test.uid', '', false);
update public.firmen set paket = 'pro', zusatz_einsatzkraefte = 2 where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe((public.plan_stand(:'gfirma')->'grenzen'->>'einsatzkraefte')::int = 32, 'Pro + 2 Einsatzkräfte = 32');
do $$ begin update public.firmen set zusatz_einsatzkraefte = 500 where id = current_setting('test.gfirma')::uuid; raise exception 'FEHLER: Kunde bucht Einsatzkräfte selbst'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin update public.firmen set steckbrief_guthaben = 500 where id = current_setting('test.gfirma')::uuid; raise exception 'FEHLER: Kunde schreibt sich Steckbriefe gut'; exception when others then if sqlerrm like 'FEHLER%' then raise; end if; end $$;
do $$ begin perform public.betreiber_zusatz(current_setting('test.gfirma')::uuid, 99, 99); raise exception 'FEHLER: Kunde nutzt Betreiber-Zusatz'; exception when insufficient_privilege then null; end $$;
reset role;
select set_config('test.uid', '', false);
delete from public.steckbrief_nutzung where firma_id = :'gfirma';
insert into public.steckbrief_nutzung (firma_id) select :'gfirma' from generate_series(1, 30);
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe(public.steckbrief_buchen(:'gfirma') = 'grenze', 'Pro: 31. Steckbrief ohne Paket gesperrt');
reset role;
select set_config('test.uid', '', false);
select pruefe(jarvis_intern.stripe_ereignis('evt_paket0000001', 'checkout.session.completed', :'gfirma', null, null, null, null, null, null, null, steckbriefe_plus => 2), 'Stripe: Steckbrief-Paket gutgeschrieben');
select pruefe(not jarvis_intern.stripe_ereignis('evt_paket0000001', 'checkout.session.completed', :'gfirma', null, null, null, null, null, null, null, steckbriefe_plus => 2), 'Stripe: Paket nur einmal');
select pruefe(jarvis_intern.stripe_ereignis('evt_kraefte00001', 'customer.subscription.updated', :'gfirma', 'pro', null, null, 'active', null, 'monat', false, kraefte => 5), 'Stripe: Einsatzkräfte gebucht');
select pruefe((select steckbrief_guthaben = 2 and zusatz_einsatzkraefte = 5 and paket = 'pro' from public.firmen where id = :'gfirma'), 'Guthaben 2, 5 Einsatzkräfte');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe(public.steckbrief_buchen(:'gfirma') is null and public.steckbrief_buchen(:'gfirma') is null, 'Paket: 2 weitere Steckbriefe');
select pruefe(public.steckbrief_buchen(:'gfirma') = 'grenze', 'Paket aufgebraucht');
select pruefe((public.plan_stand(:'gfirma')->'genutzt'->>'steckbriefe')::int = 30 and (public.plan_stand(:'gfirma')->'zusatz'->>'steckbrief_guthaben')::int = 0, 'Paket-Steckbriefe zählen nicht ins Monatskontingent');
reset role;
select set_config('test.uid', '', false);
update public.firmen set paket = 'basis' where id = :'gfirma';
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
select pruefe((public.plan_stand(:'gfirma')->'grenzen'->>'einsatzkraefte')::int = 0, 'Basis: gebuchte Einsatzkräfte zählen nicht');
reset role;
select set_config('test.uid', '', false);
insert into auth.users (id, email) values ('00000000-0000-0000-0000-00000000aab1', 'betrieb@zusatz.test');
insert into jarvis_intern.betreiber (email) values ('betrieb@zusatz.test');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aab1');
select public.betreiber_zusatz(:'gfirma', 7, 10);
select pruefe((select zusatz_einsatzkraefte = 7 and steckbrief_guthaben = 10 and probe_bis is not null from public.betreiber_firmen() where id = :'gfirma'), 'Betreiber bucht Zusatz per Rechnung und sieht ihn');
reset role;

-- Meldungen an den Betreiber, wenn sich am Abo etwas tut (08.11.2026).
reset role;
select set_config('test.uid', '', false);
delete from public.push_warteschlange;
update public.firmen set paket = 'kostenlos', abo_kuendigt = false, abo_status = null where id = :'gfirma';
select pruefe(jarvis_intern.stripe_ereignis('evt_melden000001', 'checkout.session.completed', :'gfirma', 'pro', null, null, 'active', null, 'jahr', false), 'Meldung: Abo');
select pruefe(jarvis_intern.stripe_ereignis('evt_melden000002', 'customer.subscription.updated', :'gfirma', 'pro', null, null, 'past_due', null, 'jahr', false), 'Meldung: Zahlung');
select pruefe(jarvis_intern.stripe_ereignis('evt_melden000003', 'customer.subscription.updated', :'gfirma', 'pro', null, null, 'active', '2027-11-08', 'jahr', true), 'Meldung: Kündigung');
select pruefe(jarvis_intern.stripe_ereignis('evt_melden000004', 'checkout.session.completed', :'gfirma', null, null, null, null, null, null, null, steckbriefe_plus => 10), 'Meldung: Paket');
select pruefe(jarvis_intern.stripe_ereignis('evt_melden000005', 'customer.subscription.deleted', :'gfirma', 'kostenlos', null, null, 'canceled', null, null, false, kraefte => 0), 'Meldung: Ende');
select pruefe((select array_agg(titel order by id) from public.push_warteschlange) @> array['💶 Neues Abo', '⚠️ Zahlung fehlgeschlagen', '📉 Abo gekündigt', '📄 Steckbrief-Paket gekauft', '👋 Abo beendet'], 'Betreiber bekommt alle Abo-Meldungen');
select pruefe((select text from public.push_warteschlange where titel = '📉 Abo gekündigt' limit 1) like '%Pro jährlich, läuft bis 08.11.2027', 'Kündigungsmeldung nennt Plan und Ende');
delete from public.push_warteschlange;
update public.firmen set paket = 'test' where id = :'gfirma';
update public.firmen set paket = 'pro' where id = :'gfirma';
select pruefe(not exists (select 1 from public.push_warteschlange), 'Wechsel von/zu test wird nicht gemeldet');
reset role;

-- KI-Pause für Gratis-Firmen ohne Anmeldung seit 30 Tagen (08.11.2026).
reset role;
select set_config('test.uid', '', false);
insert into public.firmen (name, paket, ki_budget_usd, erstellt) values ('Schläfer GmbH', 'kostenlos', 5.50, now() - interval '60 days') returning id as schlaefer \gset
insert into auth.users (id, email, last_sign_in_at) values ('00000000-0000-0000-0000-00000000aac1', 'schlaf@inaktiv.test', now() - interval '45 days');
insert into public.mitglieder (firma_id, user_id, rolle) values (:'schlaefer', '00000000-0000-0000-0000-00000000aac1', 'inhaber');
select pruefe(jarvis_katalog.ki_firmensperre(:'schlaefer', 0.01) = 'inaktiv', 'Gratis-Firma ohne Anmeldung seit 45 Tagen: KI pausiert');
update auth.users set last_sign_in_at = now() - interval '2 days' where id = '00000000-0000-0000-0000-00000000aac1';
select pruefe(jarvis_katalog.ki_firmensperre(:'schlaefer', 0.01) is distinct from 'inaktiv', 'Nach der Anmeldung läuft die KI wieder');
update auth.users set last_sign_in_at = now() - interval '45 days' where id = '00000000-0000-0000-0000-00000000aac1';
update public.firmen set paket = 'basis' where id = :'schlaefer';
select pruefe(jarvis_katalog.ki_firmensperre(:'schlaefer', 0.01) is null, 'Zahlende Firma wird nie pausiert');
insert into public.firmen (name, paket, ki_budget_usd) values ('Neu GmbH', 'kostenlos', 5.50) returning id as neu_inaktiv \gset
select pruefe(jarvis_katalog.ki_firmensperre(:'neu_inaktiv', 0.01) is distinct from 'inaktiv', 'Neue Firma ohne Anmeldung: noch keine Pause');
-- Rechtsprüfung S10/S20: business meals need occasion and participants; the 7 % part of a mixed receipt is checked
-- (database checks, as owner; the owner of the firm was deleted above).
insert into public.belege (firma_id, datum, lieferant, kategorie, brutto, anlass, teilnehmer) values (:'firma', current_date, 'Gasthaus', 'bewirtung', 120, 'Angebotsbesprechung', 'A. Kunde, B. Inhaber');
insert into public.belege (firma_id, datum, lieferant, kategorie, brutto, ust_satz, brutto_7) values (:'firma', current_date, 'Supermarkt', 'material', 50, 19, 20);
select pruefe((select count(*) = 1 from public.belege where kategorie = 'bewirtung' and anlass = 'Angebotsbesprechung') and (select count(*) = 1 from public.belege where brutto_7 = 20), 'Bewirtung mit Anlass/Teilnehmern und gemischter Beleg erfasst');
do $$ begin
  insert into public.belege (firma_id, datum, lieferant, kategorie, brutto, anlass) values (current_setting('test.firma')::uuid, current_date, 'Gasthaus', 'bewirtung', 80, 'Besprechung');
  raise exception 'FEHLER: Bewirtung ohne Teilnehmer';
exception when check_violation then null; end $$;
do $$ begin
  insert into public.belege (firma_id, datum, lieferant, kategorie, brutto, anlass, teilnehmer) values (current_setting('test.firma')::uuid, current_date, 'Gasthaus', 'bewirtung', 80, ' ', 'A. Kunde');
  raise exception 'FEHLER: Bewirtung mit leerem Anlass';
exception when check_violation then null; end $$;
do $$ begin
  insert into public.belege (firma_id, datum, brutto, ust_satz, brutto_7) values (current_setting('test.firma')::uuid, current_date, 50, 19, 60);
  raise exception 'FEHLER: Anteil 7 %% größer als der Beleg';
exception when check_violation then null; end $$;
do $$ begin
  insert into public.belege (firma_id, datum, brutto, ust_satz, brutto_7) values (current_setting('test.firma')::uuid, current_date, 50, 7, 10);
  raise exception 'FEHLER: Anteil 7 %% ohne 19 %%';
exception when check_violation then null; end $$;
select pruefe(true, 'Bewirtung ohne Angaben und falscher Anteil zu 7 % abgelehnt');

-- Empfehlungsprogramm (08.11.2026): Antrag ohne Login, Freischaltung durch den Betreiber, Zuordnung über den Code im
-- neuen Konto, Provision aus bezahlten Rechnungen nur in den ersten 12 Monaten, Übersicht über den geheimen Link.
reset role;
select set_config('test.uid', '', false);
set role anon;
select public.partner_bewerben('Max Meier', 'Vergabeberatung Meier', 'Max@Meier.test', 'meier.test', 'Reinigungsfirmen in NRW');
select public.partner_bewerben('Max Meier', 'Doppelt', 'max@meier.test', null, null);
select pruefe(public.partner_name('vergabeberatung-meier') is null, 'Partner-Code gilt erst nach der Freischaltung');
select pruefe((public.empfehlung_konditionen()->>'satz')::numeric = 20 and (public.empfehlung_konditionen()->>'monate')::int = 12, 'Konditionen öffentlich lesbar: 20 % für 12 Monate');
do $$ begin perform 1 from jarvis_intern.empfehlungspartner; raise exception 'FEHLER: Partnerliste ohne Login lesbar'; exception when insufficient_privilege then null; end $$;
do $$ begin perform jarvis_intern.zahlung_erfasst('evt_TEST000001', 'in_TEST000001', null, null, 100, now()); raise exception 'FEHLER: Zahlung ohne Login erfasst'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe((select count(*) = 1 from jarvis_intern.empfehlungspartner where email = 'max@meier.test' and status = 'neu'), 'Partner-Antrag gespeichert, dieselbe Adresse nur einmal');
select id as partner_id from jarvis_intern.empfehlungspartner where email = 'max@meier.test' \gset
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aa01');
do $$ begin perform public.betreiber_partner(); raise exception 'FEHLER: Partnerliste für Nicht-Betreiber'; exception when raise_exception then null; end $$;
select test_als('00000000-0000-0000-0000-00000000aab1');
select pruefe(public.betreiber_partner_setzen(:'partner_id', 'freischalten') = 'vergabeberatung-meier', 'Betreiber schaltet frei, Code aus dem Firmennamen');
select pruefe(public.partner_name('Vergabeberatung-Meier') = 'Vergabeberatung Meier', 'Partner-Link zeigt den Partnernamen');
reset role;
insert into auth.users (id, email, raw_user_meta_data) values ('00000000-0000-0000-0000-00000000ee01', 'neu@kunde.test', '{"partner": "vergabeberatung-meier"}');
select set_config('test.uid', '00000000-0000-0000-0000-00000000ee01', false);
insert into public.firmen (name, paket) values ('Empfohlen GmbH', 'kostenlos') returning id as empf_firma \gset
select set_config('test.uid', '', false);
insert into public.firmen (name, paket) values ('Ohne Partner GmbH', 'kostenlos') returning id as ohne_firma \gset
select pruefe((select count(*) = 1 from jarvis_intern.empfehlungen where firma_id = :'empf_firma' and partner_id = :'partner_id'), 'Neue Firma über den Partner-Link dem Partner zugeordnet');
select pruefe(jarvis_intern.zahlung_erfasst('evt_TEST000002', 'in_TEST000002', null, :'empf_firma', 5900, now() - interval '1 day'), 'Erste Zahlung erfasst');
select pruefe(not jarvis_intern.zahlung_erfasst('evt_TEST000002', 'in_TEST000002', null, :'empf_firma', 5900, now()), 'Dasselbe Ereignis zählt nur einmal');
update public.firmen set stripe_kunde = 'cus_TEST1234567' where id = :'empf_firma';
select jarvis_intern.zahlung_erfasst('evt_TEST000003', 'in_TEST000003', 'cus_TEST1234567', null, 5900, now());
select jarvis_intern.zahlung_erfasst('evt_TEST000004', 'in_TEST000004', null, :'empf_firma', 5900, now() + interval '13 months');
select jarvis_intern.zahlung_erfasst('evt_TEST000005', 'in_TEST000005', null, :'ohne_firma', 5900, now());
select pruefe((select count(*) = 2 and sum(provision_cent) = 2360 from jarvis_intern.provisionen where partner_id = :'partner_id'), '20 % Provision je Zahlung, Kunde auch über die Stripe-Kundennummer, nach 12 Monaten keine mehr');
select pruefe((select count(*) = 0 from jarvis_intern.provisionen where firma_id = :'ohne_firma'), 'Firma ohne Partner bringt keine Provision');
select token as partner_token from jarvis_intern.empfehlungspartner where id = :'partner_id' \gset
set role anon;
select pruefe((public.partner_uebersicht(:'partner_token')->>'offen_cent')::int = 2360 and (public.partner_uebersicht(:'partner_token')->>'kunden')::int = 1, 'Partner sieht seine Zahlen über den geheimen Link');
select pruefe(public.partner_uebersicht('falsch') is null, 'Falscher Link zeigt nichts');
reset role;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aab1');
select public.betreiber_partner_setzen(:'partner_id', 'ausgezahlt');
select pruefe((public.betreiber_partner()->'partner'->0->>'offen_cent')::int = 0 and (public.betreiber_partner()->'partner'->0->>'bezahlt_cent')::int = 2360, 'Betreiber hakt die Auszahlung ab');
select public.betreiber_partner_setzen(:'partner_id', 'sperren');
reset role;
select jarvis_intern.zahlung_erfasst('evt_TEST000006', 'in_TEST000006', null, :'empf_firma', 5900, now());
select pruefe((select count(*) = 2 from jarvis_intern.provisionen where partner_id = :'partner_id'), 'Gesperrter Partner bekommt keine neue Provision');

-- Marktübersicht aus dem Cache (09.11.2026): nur angemeldete Büro-Rollen, ohne Login gesperrt.
set role anon;
do $$ begin perform public.katalog_statistik(gen_random_uuid()); raise exception 'FEHLER: Marktstatistik ohne Login'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe((select daten ? 'wiederkehrend' from jarvis_intern.sitemap_cache where name = 'katalog'), 'Marktstatistik im Cache');
-- Erstattungen (09.11.2026): Provision entfällt, ausgezahlte wird mit der nächsten Auszahlung verrechnet.
set role authenticated;
do $$ begin perform jarvis_intern.erstattung_erfasst('evt_TEST000009', 'ch_TEST000009', 'in_TEST000002', null, 100, now()); raise exception 'FEHLER: Erstattung ohne Login erfasst'; exception when insufficient_privilege then null; end $$;
reset role;
select pruefe(jarvis_intern.erstattung_erfasst('evt_TEST000010', 'ch_TEST000010', 'in_TEST000002', null, 5900, now() - interval '1 day'), 'Volle Erstattung über die Rechnung erfasst');
select pruefe(not jarvis_intern.erstattung_erfasst('evt_TEST000010', 'ch_TEST000010', 'in_TEST000002', null, 5900, now()), 'Dasselbe Erstattungs-Ereignis zählt nur einmal');
select jarvis_intern.erstattung_erfasst('evt_TEST000011', 'ch_TEST000011', null, 'cus_TEST1234567', 2000, now());
select jarvis_intern.erstattung_erfasst('evt_TEST000012', 'ch_TEST000011', null, 'cus_TEST1234567', 2000, now());
select jarvis_intern.erstattung_erfasst('evt_TEST000013', 'ch_TEST000011', null, 'cus_TEST1234567', 5900, now());
select jarvis_intern.erstattung_erfasst('evt_TEST000014', 'ch_TEST000014', null, 'cus_UNBEKANNT99', 100, now());
select pruefe((select count(*) = 3 and sum(provision_cent) = 2360 from jarvis_intern.provision_storno where partner_id = :'partner_id'), 'Teil-Erstattungen über die Stripe-Kundennummer, gleicher Stand zählt nicht doppelt, nie mehr als die Provision');
select pruefe((select count(*) = 0 from jarvis_intern.provision_storno where zahlung = 'ch_TEST000014'), 'Zahlung ohne Provision ändert nichts');
set role anon;
select pruefe((public.partner_uebersicht(:'partner_token')->>'offen_cent')::int = -2360 and (public.partner_uebersicht(:'partner_token')->>'storniert_cent')::int = 2360, 'Bereits ausgezahlte Provision wird verrechnet');
reset role;
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000aab1');
select public.betreiber_partner_setzen(:'partner_id', 'ausgezahlt');
select pruefe((public.betreiber_partner()->'partner'->0->>'offen_cent')::int = 0 and (public.betreiber_partner()->'partner'->0->>'bezahlt_cent')::int = 0, 'Verrechnung mit der Auszahlung abgehakt');
reset role;

-- Google-Seiten (08.11.2026): Bundesland aus dem NUTS-Code, Zahlen je Gewerk und Land aus dem Cache, Sitemap offener
-- Bekanntmachungen; ohne Login nur über die Funktionen.
reset role;
select pruefe(jarvis_intern.nuts_land('Kreis Wesel · 47475 Kamp-Lintfort DEA1F') = 'A' and jarvis_intern.nuts_land('DEE0D · DEE0D') = 'E'
  and jarvis_intern.nuts_land('Deggendorf') is null and jarvis_intern.nuts_land('D-02977 Hoyerswerda') is null, 'Bundesland aus dem NUTS-Code');
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,cpv,ort)
values ('bks:seo1','bks','seo1','v1',now() - interval '2 days','Unterhaltsreinigung Schulen','https://example.test/seo1','Stadt Köln','buyer-seo','offen',now() + interval '20 days','{90911200}','50667 Köln DEA23'),
       ('bks:seo2','bks','seo2','v1',now() - interval '3 days','Glasreinigung Rathaus','https://example.test/seo2','Stadt Fürth','buyer-seo2','offen',now() - interval '1 day','{90911300}','90762 Fürth DE253');
insert into jarvis_intern.gewerk_cache (schluessel, praefixe) values ('90911,90919,90910', array['90911','90919','90910']) on conflict do nothing;
select jarvis_intern.gewerk_aktualisieren();
set role anon;
select pruefe((public.gewerk_land_statistik(array['90911','90919','90910'], 'A')->>'offen')::int >= 1
  and public.gewerk_land_statistik(array['90911','90919','90910'], 'A')->'beispiele' @> '[{"id": "bks:seo1"}]', 'NRW-Seite Gebäudereinigung mit offener Ausschreibung');
select pruefe((public.gewerk_land_statistik(array['90911','90919','90910'], '2')->>'offen')::int = 0 and (public.gewerk_land_statistik(array['90911','90919','90910'], '2')->>'monat')::int >= 1, 'Bayern: abgelaufene zählt im Monat, nicht als offen');
select pruefe((public.gewerk_land_statistik(array['90911'], 'C')->>'monat')::int = 0, 'Land ohne Ausschreibungen: leere Zahlen');
select pruefe(exists (select 1 from public.sitemap_ausschreibungen() where id = 'bks:seo1') and not exists (select 1 from public.sitemap_ausschreibungen() where id = 'bks:seo2'), 'Sitemap nur mit offenen Ausschreibungen');
reset role;
select jarvis_intern.sitemaps_aktualisieren();
set role anon;
select pruefe(public.sitemap_ausschreibungen_json() @> '[["bks:seo1"]]' and not public.sitemap_ausschreibungen_json() @> '[["bks:seo2"]]', 'Sitemap als JSON ohne Zeilengrenze');
do $$ begin perform 1 from jarvis_intern.gewerk_land_cache; raise exception 'FEHLER: Länder-Cache ohne Login lesbar'; exception when insufficient_privilege then null; end $$;
reset role;

-- Öffentliche Auftraggeber-Seiten (08.11.2026): offene und frühere Ausschreibungen, Zuschlag nur als Wert, keine Gewinnernamen.
reset role;
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,cpv,ort,zuschlaege)
values ('bks:seo3','bks','seo3','v1',now() - interval '200 days','Unterhaltsreinigung Rathaus 2026','https://example.test/seo3','Stadt Köln','buyer-seo','vergeben',now() - interval '150 days','{90911200}','50667 Köln DEA23',
        '[{"id":"z1","datum":null,"gewinner":["Max Mustermann Reinigung"],"wert":120000,"waehrung":"EUR","status":"active"}]');
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,cpv,ort)
values ('bks:seo4','bks','seo4','v1',now() - interval '10 days','Fremde Ausschreibung','https://example.test/seo4','Gemeinde Anderswo','buyer-seo','offen',now() + interval '9 days','{90911200}','DE300');
select pruefe(jarvis_intern.ag_slug('Stadt Köln – Amt für Gebäude') = 'stadt-koeln-amt-fuer-gebaeude', 'Slug aus dem Namen');
set role anon;
select pruefe(public.auftraggeber_oeffentlich('stadt-koeln')->>'name' = 'Stadt Köln' and (public.auftraggeber_oeffentlich('stadt-koeln')->>'offen_anzahl')::int = 1
  and (public.auftraggeber_oeffentlich('stadt-koeln')->>'gesamt')::int = 2, 'Auftraggeber-Seite: Name, offene und alle Ausschreibungen');
select pruefe(position('Fremde Ausschreibung' in public.auftraggeber_oeffentlich('stadt-koeln')::text) = 0, 'Gleiche Auftraggeber-ID, anderer Name: nicht vermischt');
select pruefe((public.auftraggeber_oeffentlich('stadt-koeln')->'frueher'->0->>'zuschlag_wert')::numeric = 120000
  and position('Mustermann' in public.auftraggeber_oeffentlich('stadt-koeln')::text) = 0, 'Zuschlag nur als Wert, kein Gewinnername');
select pruefe(public.auftraggeber_oeffentlich('gibt-es-nicht') is null and public.auftraggeber_oeffentlich('buyer-seo') is null, 'Unbekannter Auftraggeber: nichts');
reset role;
select jarvis_intern.sitemaps_aktualisieren();
set role anon;
-- Seit 08.12.2026 nur Auftraggeber mit mindestens 3 Ausschreibungen in 12 Monaten (sonst dünne Seite, noindex).
select pruefe(not public.sitemap_auftraggeber_json() @> '[["stadt-koeln"]]' and not public.sitemap_auftraggeber_json() @> '[["gemeinde-anderswo"]]', 'Auftraggeber mit weniger als 3 Ausschreibungen nicht in der Sitemap');
select pruefe(public.demo_eintrag('bks:seo1')->>'auftraggeber_seite' = 'stadt-koeln', 'Ausschreibung nennt die Auftraggeber-Seite');
reset role;
insert into public.vergabekatalog(id,quelle,quelle_id,version,quell_datum,titel,link,auftraggeber,auftraggeber_id,status,frist,cpv,ort)
values ('bks:seo5','bks','seo5','v1',now() - interval '30 days','Glasreinigung Rathaus','https://example.test/seo5','Stadt Köln','buyer-seo','vergeben',now() - interval '5 days','{90911300}','50667 Köln DEA23');
select jarvis_intern.sitemaps_aktualisieren();
set role anon;
select pruefe(public.sitemap_auftraggeber_json() @> '[["stadt-koeln"]]' and not public.sitemap_auftraggeber_json() @> '[["gemeinde-anderswo"]]', 'Auftraggeber ab 3 Ausschreibungen in der Sitemap');
reset role;
delete from public.vergabekatalog where id = 'bks:seo5';
select jarvis_intern.sitemaps_aktualisieren();
-- Eindeutige Auftraggeber-Kennung aus Name und PLZ (gleiche Quell-ID, verschiedene Behörden: getrennt).
select pruefe((select auftraggeber_id from public.vergabekatalog where id = 'bks:seo4') = 'bks:gemeinde-anderswo'
  and (select auftraggeber_id from public.vergabekatalog where id = 'bks:seo1') = 'bks:stadt-koeln', 'Auftraggeber-Kennung aus dem Namen statt aus der Quell-ID');
select pruefe(jarvis_intern.ag_schluessel('Stadt Köln', '{"buyer":{"id":"ORG-1"},"parties":[{"id":"ORG-1","address":{"postalCode":"D-50667"}}]}', 'bks:x') = 'bks:stadt-koeln:50667'
  and jarvis_intern.ag_schluessel('Auftraggeber nicht angegeben', '{}', 'bks:x') = 'bks:unbekannt:bks:x', 'Kennung mit PLZ; ohne Namen je Bekanntmachung');
update public.vergabekatalog set auftraggeber_id = 'manipuliert' where id = 'bks:seo4';
select pruefe((select auftraggeber_id from public.vergabekatalog where id = 'bks:seo4') = 'bks:gemeinde-anderswo', 'Kennung wird immer aus Name und PLZ berechnet');
set role anon;
reset role;

set role anon;
do $$ begin perform 1 from jarvis_intern.sitemap_cache; raise exception 'FEHLER: Sitemap-Cache ohne Login lesbar'; exception when insufficient_privilege then null; end $$;
reset role;

-- Live-Zahlen der Startseite (09.11.2026): aus dem Cache, ohne Login lesbar.
reset role;
select jarvis_intern.sitemaps_aktualisieren();
set role anon;
select pruefe((public.start_zahlen()->>'woche')::int >= 1 and (public.start_zahlen()->>'offen')::int >= 1, 'Startseite: Zahlen der Woche und offene Ausschreibungen');
reset role;

-- Herkunft der Anmeldung (08.11.2026): aus den Anmeldedaten in die Firma, danach nicht mehr änderbar.
reset role;
insert into auth.users (id, email, raw_user_meta_data) values ('00000000-0000-0000-0000-00000000ee09', 'herkunft@kunde.test', '{"herkunft": {"quelle": "linkedin", "medium": "social", "kampagne": "", "verweis": ""}}');
set role authenticated;
select test_als('00000000-0000-0000-0000-00000000ee09');
select public.firma_anlegen('Herkunft GmbH') as herkunft_firma \gset
select pruefe((select herkunft->>'quelle' = 'linkedin' and herkunft->>'medium' = 'social' from public.firmen where id = :'herkunft_firma'), 'Herkunft der Anmeldung an der Firma');
update public.firmen set herkunft = '{"quelle": "geschummelt"}' where id = :'herkunft_firma';
select pruefe((select herkunft->>'quelle' = 'linkedin' from public.firmen where id = :'herkunft_firma'), 'Herkunft nicht vom Kunden änderbar');
reset role;
select test_als('');

-- Suche abonnieren (10.11.2026): only the worker's database role creates subscriptions; confirm and unsubscribe by token.
reset role;
select test_als('');
set role anon;
do $$ begin perform jarvis_intern.such_abo_anlegen('a@b.de', 'reinigung', '', 'x'); raise exception 'FEHLER: anon legt Abo an'; exception when insufficient_privilege then null; end $$;
do $$ begin perform 1 from jarvis_intern.such_abos; raise exception 'FEHLER: anon liest Abos'; exception when insufficient_privilege then null; end $$;
select pruefe(public.such_abo_bestaetigen('zu-kurz') is null and public.such_abo_abmelden(repeat('a', 64)) = false and public.such_abo_zeigen(repeat('a', 64)) is null, 'Abo: unbekanntes Token tut nichts');
reset role;
select jarvis_intern.such_abo_anlegen(' Kunde@Abo.Test ', 'Unterhaltsreinigung', '52', 'Einwilligung Test') ->> 'token' as abotoken \gset
select pruefe(:'abotoken' ~ '^[0-9a-f]{64}$', 'Abo angelegt, Token 64 Zeichen');
select pruefe(jarvis_intern.such_abo_anlegen('kunde@abo.test', 'Unterhaltsreinigung', '52', 'x') ->> 'status' = 'warten', 'Abo: zweite Anfrage binnen 10 Minuten schickt keine Mail');
select pruefe((select bestaetigt is null and email = 'kunde@abo.test' from jarvis_intern.such_abos where token = :'abotoken'), 'Abo: Adresse kleingeschrieben, noch nicht bestätigt');
do $$ begin perform jarvis_intern.such_abo_anlegen('kunde@abo.test', '', '', 'x'); raise exception 'FEHLER: Abo ohne Suche'; exception when others then if sqlerrm <> 'EINGABE' then raise; end if; end $$;
do $$ begin perform jarvis_intern.such_abo_anlegen('keine-adresse', 'x', '', 'x'); raise exception 'FEHLER: Abo ohne gültige Adresse'; exception when others then if sqlerrm <> 'EINGABE' then raise; end if; end $$;
set role anon;
select pruefe(public.such_abo_bestaetigen(:'abotoken') ->> 'suche' = 'Unterhaltsreinigung', 'Abo: Bestätigung per Token ohne Anmeldung');
select pruefe(public.such_abo_zeigen(:'abotoken') ->> 'gebiet' = '52', 'Abo: Abmeldeseite zeigt die Suche');
reset role;
select pruefe((select bestaetigt is not null from jarvis_intern.such_abos where token = :'abotoken'), 'Abo bestätigt');
select pruefe(jarvis_intern.such_abo_anlegen('kunde@abo.test', 'Unterhaltsreinigung', '52', 'x') ->> 'status' = 'schon', 'Abo: bestätigtes Abo wird nicht doppelt angelegt');
insert into jarvis_intern.such_abos (email, suche, einwilligung) select 'viele@abo.test', 'suche' || n, 'x' from generate_series(1, 5) n;
select pruefe(jarvis_intern.such_abo_anlegen('viele@abo.test', 'noch eine', '', 'x') ->> 'status' = 'zu_viele', 'Abo: höchstens 5 offene Bestätigungen je Adresse');
update jarvis_intern.such_abos set erstellt = now() - interval '8 days' where email = 'viele@abo.test';
select jarvis_intern.such_abo_anlegen('neu@abo.test', 'maler', '', 'x');
select pruefe((select count(*) = 0 from jarvis_intern.such_abos where email = 'viele@abo.test'), 'Abo: unbestätigte Einträge nach 7 Tagen gelöscht');
select pruefe((select count(*) >= 0 from jarvis_intern.such_abo_treffer('Unterhaltsreinigung', '52', now() - interval '7 days')), 'Abo: Treffersuche läuft');
set role anon;
select pruefe(public.such_abo_abmelden(:'abotoken'), 'Abo: Abmelden per Token');
reset role;
select pruefe((select count(*) = 0 from jarvis_intern.such_abos where email = 'kunde@abo.test'), 'Abo: Abmelden löscht die Adresse');

-- Visits from outside (11.11.2026): only the worker's database role counts; only numbers per day, channel and source.
select test_als('');
set role anon;
do $$ begin perform jarvis_intern.besuch_zaehlen('ki', 'chatgpt'); raise exception 'FEHLER: anon zählt Besuche'; exception when insufficient_privilege then null; end $$;
do $$ begin perform 1 from jarvis_intern.besuche_tag; raise exception 'FEHLER: anon liest Besuche'; exception when insufficient_privilege then null; end $$;
reset role;
select jarvis_intern.besuch_zaehlen('ki', 'chatgpt');
select jarvis_intern.besuch_zaehlen('ki', 'ChatGPT');
select jarvis_intern.besuch_zaehlen('suche', 'google');
select jarvis_intern.besuch_zaehlen('unsinn', 'x');
select jarvis_intern.besuch_zaehlen('ki', '  ');
select pruefe((select n = 2 from jarvis_intern.besuche_tag where kanal = 'ki' and quelle = 'chatgpt') and (select count(*) = 2 from jarvis_intern.besuche_tag), 'Besuche: zählt je Tag, Kanal und Quelle; unbekannter Kanal und leere Quelle zählen nicht');
select test_als('00000000-0000-0000-0000-0000000000b1');
select pruefe((select jsonb_array_length(b->'besuche') = 2 and b->'besuche'->0->>'quelle' = 'chatgpt' and (b->'besuche'->0->>'t30')::int = 2 and (b->'besuche'->0->>'t7')::int = 2 from public.betreiber_betrieb() b), 'Betreiber sieht die Besuche von außen');
select test_als('');
reset role;

\echo ALLE TESTS OK
