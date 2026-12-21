-- Run this once in Supabase: SQL Editor > New query > paste > Run.

create table if not exists public.days (
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  date       date not null,
  sleep      numeric,
  hrv        numeric,
  energy     int check (energy between 1 and 5),
  mood       int check (mood between 1 and 5),
  sad        boolean not null default false,
  irritable  boolean not null default false,
  weight     numeric,
  period     boolean not null default false,
  spotting   boolean not null default false,
  foods      text not null default '',
  notes      text not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, date)
);

-- Only a signed-in user can touch rows, and only their own.
alter table public.days enable row level security;

drop policy if exists "own rows" on public.days;
create policy "own rows" on public.days
  for all
  to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- Nobody who is signed out can do anything with the table.
revoke all on public.days from anon;
