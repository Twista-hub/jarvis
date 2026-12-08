-- Authority pages in the sitemap only with at least 3 notices in the last 12 months (08.12.2026).
-- Google knew ~15,000 addresses of crewtender.eu but indexed only ~430; 14,566 stayed "discovered – currently not
-- indexed". About 9,200 of the addresses are authority pages, many with a single notice: then the page repeats the
-- one tender page. Such pages now carry "noindex, follow" (web/src/seo-seiten.ts, same threshold) and leave the
-- sitemap, so the crawler spends its few visits on pages with own content.
create or replace function jarvis_intern.sitemap_auftraggeber_berechnen() returns jsonb
language sql stable set search_path = '' as $$
  select coalesce(jsonb_agg(jsonb_build_array(x.s, x.zuletzt) order by x.n desc, x.zuletzt desc), '[]'::jsonb) from (
    select jarvis_intern.ag_slug(v.auftraggeber) as s, max(v.quell_datum)::date as zuletzt, count(*) as n from public.vergabekatalog v
    where v.quelle = 'bks' and v.quell_datum > now() - interval '1 year'
    group by 1 having jarvis_intern.ag_slug(v.auftraggeber) is not null and jarvis_intern.ag_slug(v.auftraggeber) <> 'auftraggeber-nicht-angegeben'
      and count(*) >= 3
    order by count(*) desc, max(v.quell_datum) desc limit 45000) x
$$;

select jarvis_intern.sitemaps_aktualisieren();
