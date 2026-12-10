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
