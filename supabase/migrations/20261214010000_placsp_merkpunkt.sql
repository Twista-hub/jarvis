-- Spain: PLACSP (Ministerio de Hacienda) ATOM feeds 643 and 1044 are read incrementally by alarm/placsp.py. The merkpunkt
-- is the newest change already read per feed, so every file is downloaded only once (Hacienda's answer of 14.12.2026:
-- the ATOM files are the intended mechanism for automated reuse). Internal schema, not reachable through the API.
create table if not exists jarvis_intern.quellen_stand (
  quelle text primary key check (length(quelle) <= 60),
  merkpunkt timestamptz,
  stand timestamptz not null default now()
);
revoke all on jarvis_intern.quellen_stand from public, authenticated, anon;
