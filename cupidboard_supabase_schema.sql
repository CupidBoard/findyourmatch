-- CUPIDBOARD SUPABASE STARTER SCHEMA
-- Supabase Dashboard -> SQL Editor -> New query -> paste and Run.
-- Also enable Authentication -> Providers -> Anonymous sign-ins.
-- IMPORTANT: this starter deliberately keeps private profile answers in a
-- separate owner/host-only table. Do not store sensitive answers in public_cards.

create extension if not exists pgcrypto;

create table if not exists public.cupid_profiles (
  id text primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  handle text not null,
  avatar text not null default '💘',
  vibe text not null default '',
  bio text not null default '',
  ideal_date text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.cupid_profile_private (
  profile_id text primary key references public.cupid_profiles(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  details jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.cupid_matches (
  id text primary key,
  user_profile_id text,
  partner_profile_id text,
  user_handle text not null,
  user_avatar text not null default '💘',
  partner_handle text not null,
  partner_avatar text not null default '💘',
  reason text not null default '',
  partner_date text not null default '',
  score integer not null default 0,
  matched_at timestamptz not null default now(),
  created_by uuid not null references auth.users(id)
);

create table if not exists public.cupid_suggestions (
  id text primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  author text not null default 'Guest',
  category text not null default '',
  title text not null,
  details text not null default '',
  votes integer not null default 0 check (votes >= 0),
  created_at timestamptz not null default now()
);

-- Host allow-list. Only a trusted project administrator adds a row here.
create table if not exists public.cupid_hosts (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create or replace function public.is_cupid_host()
returns boolean language sql stable security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.cupid_hosts h
    where h.user_id = (select auth.uid())
  );
$$;

alter table public.cupid_profiles enable row level security;
alter table public.cupid_profile_private enable row level security;
alter table public.cupid_matches enable row level security;
alter table public.cupid_suggestions enable row level security;
alter table public.cupid_hosts enable row level security;

-- Public pool cards: authenticated guests can view, owners create/update/delete.
drop policy if exists "pool cards readable by guests" on public.cupid_profiles;
create policy "pool cards readable by guests" on public.cupid_profiles
for select to authenticated using (true);

drop policy if exists "guests create own profile" on public.cupid_profiles;
create policy "guests create own profile" on public.cupid_profiles
for insert to authenticated with check (owner_id = (select auth.uid()));

drop policy if exists "owners or hosts update profile" on public.cupid_profiles;
create policy "owners or hosts update profile" on public.cupid_profiles
for update to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host())
with check (owner_id = (select auth.uid()) or public.is_cupid_host());

drop policy if exists "owners or hosts delete profile" on public.cupid_profiles;
create policy "owners or hosts delete profile" on public.cupid_profiles
for delete to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host());

-- Private matching answers: never readable by other guests.
drop policy if exists "private answers owner or host read" on public.cupid_profile_private;
create policy "private answers owner or host read" on public.cupid_profile_private
for select to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host());

drop policy if exists "guest creates own private answers" on public.cupid_profile_private;
create policy "guest creates own private answers" on public.cupid_profile_private
for insert to authenticated with check (owner_id = (select auth.uid()));

drop policy if exists "owner or host updates private answers" on public.cupid_profile_private;
create policy "owner or host updates private answers" on public.cupid_profile_private
for update to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host())
with check (owner_id = (select auth.uid()) or public.is_cupid_host());

drop policy if exists "owner or host deletes private answers" on public.cupid_profile_private;
create policy "owner or host deletes private answers" on public.cupid_profile_private
for delete to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host());

-- Match history is shared/readable by guests; only hosts can write it.
drop policy if exists "guests read match archive" on public.cupid_matches;
create policy "guests read match archive" on public.cupid_matches
for select to authenticated using (true);

drop policy if exists "hosts insert matches" on public.cupid_matches;
create policy "hosts insert matches" on public.cupid_matches
for insert to authenticated with check (public.is_cupid_host());

drop policy if exists "hosts update matches" on public.cupid_matches;
create policy "hosts update matches" on public.cupid_matches
for update to authenticated
using (public.is_cupid_host()) with check (public.is_cupid_host());

drop policy if exists "hosts delete matches" on public.cupid_matches;
create policy "hosts delete matches" on public.cupid_matches
for delete to authenticated using (public.is_cupid_host());

-- Suggestions can be read by all guests; users can create/edit/delete their own.
drop policy if exists "guests read suggestions" on public.cupid_suggestions;
create policy "guests read suggestions" on public.cupid_suggestions
for select to authenticated using (true);

drop policy if exists "guests create own suggestions" on public.cupid_suggestions;
create policy "guests create own suggestions" on public.cupid_suggestions
for insert to authenticated with check (owner_id = (select auth.uid()));

drop policy if exists "owners or hosts update suggestions" on public.cupid_suggestions;
create policy "owners or hosts update suggestions" on public.cupid_suggestions
for update to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host())
with check (owner_id = (select auth.uid()) or public.is_cupid_host());

drop policy if exists "owners or hosts delete suggestions" on public.cupid_suggestions;
create policy "owners or hosts delete suggestions" on public.cupid_suggestions
for delete to authenticated
using (owner_id = (select auth.uid()) or public.is_cupid_host());

drop policy if exists "hosts read host allowlist" on public.cupid_hosts;
create policy "hosts read host allowlist" on public.cupid_hosts
for select to authenticated using (public.is_cupid_host());

-- Enable Realtime on shared data tables.
do $$ begin alter publication supabase_realtime add table public.cupid_profiles;
exception when duplicate_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.cupid_matches;
exception when duplicate_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.cupid_suggestions;
exception when duplicate_object then null; end $$;

create index if not exists cupid_profiles_owner_idx on public.cupid_profiles(owner_id);
create index if not exists cupid_matches_date_idx on public.cupid_matches(matched_at desc);
create index if not exists cupid_suggestions_date_idx on public.cupid_suggestions(created_at desc);
