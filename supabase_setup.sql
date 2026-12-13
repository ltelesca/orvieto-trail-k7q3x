-- The Orvieto Trail: shared scoreboard table.
-- Paste this into Supabase > SQL Editor and press Run.
create table public.scores (
  id bigint generated always as identity primary key,
  run_id text not null,
  n text not null check (char_length(n) between 1 and 16),
  s integer not null check (s between 0 and 10000),
  f integer,
  w integer not null check (w in (-1, 0, 1)),
  car text check (char_length(car) <= 12),
  rt text check (char_length(rt) <= 8),
  km integer,
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

-- Players can read the scoreboard and add their own run.
-- Nobody can edit or delete scores through the game.
create policy "Anyone can read scores" on public.scores
  for select to anon using (true);
create policy "Anyone can add a score" on public.scores
  for insert to anon with check (true);
