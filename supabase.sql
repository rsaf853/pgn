-- pgn: private notes + move comments.
-- Run this once in the Supabase SQL editor (same project as e4e5.uk).
-- The table is readable/writable ONLY by a logged-in user; anonymous
-- visitors get nothing. This matches e4e5.uk, where the only account
-- is the owner's. If sign-ups are ever opened, tighten the policy to
-- your own user id:  using (auth.uid() = '<your-user-uuid>')

create table if not exists public.pgn_notes (
  game_id    text primary key,
  note       text not null default '',
  comments   jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.pgn_notes enable row level security;

drop policy if exists "pgn_notes owner only" on public.pgn_notes;
create policy "pgn_notes owner only"
  on public.pgn_notes
  for all
  to authenticated
  using (true)
  with check (true);

-- pgn: hidden games (owner chooses which games are visible).
-- Anyone may read the list (so hidden games stay hidden for visitors);
-- only a logged-in user may change it.
create table if not exists public.pgn_hidden (
  game_id    text primary key,
  created_at timestamptz not null default now()
);

alter table public.pgn_hidden enable row level security;

drop policy if exists "pgn_hidden public read" on public.pgn_hidden;
create policy "pgn_hidden public read"
  on public.pgn_hidden
  for select
  to anon, authenticated
  using (true);

drop policy if exists "pgn_hidden owner write" on public.pgn_hidden;
create policy "pgn_hidden owner write"
  on public.pgn_hidden
  for all
  to authenticated
  using (true)
  with check (true);
