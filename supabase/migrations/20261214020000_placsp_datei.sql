-- PLACSP: the chain is read back to the last archived ATOM file (its name never changes), not to an entry time: the
-- aggregated regional platforms (feed 1044) deliver changes days later with their original time stamps.
alter table jarvis_intern.quellen_stand add column if not exists datei text check (length(datei) <= 500);
