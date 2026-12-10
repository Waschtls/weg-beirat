-- Schema des Supabase-Projekts weg-beirat (Stand Dez 2026)
create table public.vorgaenge (
  id text primary key default ('v' || substr(md5(random()::text), 1, 10)),
  nr integer not null,
  thema text not null default '',
  forderung text not null default '',
  status text not null default 'Offen',
  frist date,
  zustaendig text not null default '',
  stand text not null default '',
  quelle text not null default '',
  verlauf jsonb not null default '[]'::jsonb,
  tags text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table public.board_config (
  id integer primary key default 1 check (id = 1),
  spalten jsonb not null,
  updated_at timestamptz not null default now()
);
-- RLS aktiv, Policies erlauben anon/authenticated lesen und schreiben (App ohne Login).
-- Realtime: beide Tabellen in der Publication supabase_realtime.

-- Hinweise für die Glocke: vom Abendcheck automatisch eingearbeitete Änderungen
create table public.neuigkeiten (
  id bigint generated always as identity primary key,
  vorgang_id text references public.vorgaenge(id) on delete cascade,
  nr integer,
  art text not null default 'update' check (art in ('neu','update')),
  text text not null default '',
  quelle text not null default '',
  gelesen boolean not null default false,
  created_at timestamptz not null default now()
);

-- Erweiterung Dez 2026
alter table public.vorgaenge add column angebote jsonb not null default '[]'::jsonb, add column anhaenge jsonb not null default '[]'::jsonb, add column beschlussvorschlag text not null default '';
create table public.beschluesse (id text primary key, jahr integer, versammlung date, top text, titel text, inhalt text, status text check (status in ('Offen','In Umsetzung','Umgesetzt','Aufgehoben')), frist date, vorgang_id text references public.vorgaenge(id) on delete set null, notiz text, created_at timestamptz, updated_at timestamptz);
-- Storage-Bucket anhaenge (öffentlich lesbar, max. 15 MB, Bilder und PDF)

-- Zusammenführen
alter table public.vorgaenge add column merged_into text references public.vorgaenge(id) on delete set null, add column merged_at timestamptz;
