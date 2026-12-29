-- Projet de démonstration : salons Zone. À exécuter dans Supabase > SQL Editor.
create table if not exists public.rooms (
  code text primary key check (code ~ '^[A-Z0-9]{5}$'),
  host_id uuid not null,
  status text not null default 'lobby' check (status in ('lobby','playing','ended')),
  players jsonb not null default '[]'::jsonb,
  settings jsonb not null default '{}'::jsonb,
  game jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
alter table public.rooms enable row level security;
-- MVP ouvert pour les tests entre amis : toute personne disposant du code peut lire/mettre à jour.
-- Avant publication, remplacer ces politiques par des RPC sécurisées et une vraie authentification.
drop policy if exists "rooms read for playtest" on public.rooms;
drop policy if exists "rooms insert for playtest" on public.rooms;
drop policy if exists "rooms update for playtest" on public.rooms;
create policy "rooms read for playtest" on public.rooms for select to anon, authenticated using (true);
create policy "rooms insert for playtest" on public.rooms for insert to anon, authenticated with check (true);
create policy "rooms update for playtest" on public.rooms for update to anon, authenticated using (true) with check (true);
alter publication supabase_realtime add table public.rooms;
