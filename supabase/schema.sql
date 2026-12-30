create extension if not exists pgcrypto;

-- 1. Join Pool cards
create table if not exists public.pool_profiles (
  id uuid primary key default gen_random_uuid(),
  handle text not null,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists idx_pool_profiles_handle on public.pool_profiles (lower(handle));
create index if not exists idx_pool_profiles_created on public.pool_profiles (created_at desc);

-- 2. Matches & CUPID-XXXX codes
create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  a_handle text not null,
  b_handle text not null,
  match_code text unique not null,
  score int not null default 70,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists idx_matches_code on public.matches (upper(match_code));
create index if not exists idx_matches_created on public.matches (created_at desc);

-- 3. Match chat messages
create table if not exists public.match_messages (
  id uuid primary key default gen_random_uuid(),
  match_id uuid not null references public.matches(id) on delete cascade,
  sender_handle text not null,
  body text not null,
  created_at timestamptz not null default now()
);
create index if not exists idx_match_messages_room on public.match_messages (match_id, created_at asc);

-- 4. Paid live preview requests (₱50=30m, ₱100=1h, ₱150=2h, ₱600=12h, ₱1000=24h)
create table if not exists public.spotlight_requests (
  id uuid primary key default gen_random_uuid(),
  handle text not null,
  amount int not null,
  hours numeric not null,
  ref_code text not null,
  status text not null default 'pending',
  expires_at timestamptz,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists idx_spotlight_requests_status on public.spotlight_requests (status, created_at desc);

-- 5. Private verdicts / pitches
create table if not exists public.verdicts (
  id uuid primary key default gen_random_uuid(),
  target_handle text not null,
  applicant_handle text not null,
  verdict text not null,
  pitch text not null,
  created_at timestamptz not null default now()
);
create index if not exists idx_verdicts_target on public.verdicts (lower(target_handle), created_at desc);

-- 6. Community suggestions
create table if not exists public.suggestions (
  id uuid primary key default gen_random_uuid(),
  author text not null default 'Anonymous',
  category text not null default 'Segment Format',
  title text not null,
  details text not null,
  votes int not null default 1,
  created_at timestamptz not null default now()
);
create index if not exists idx_suggestions_created on public.suggestions (created_at desc);

-- 7. Support shoutouts & approval queue
create table if not exists public.shoutouts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  tier_label text not null default '🥐 Pastry + Latte',
  amount numeric,
  ref_code text not null,
  message text not null default '',
  status text not null default 'pending',
  duration_hours numeric not null default 1,
  expires_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists idx_shoutouts_status on public.shoutouts (status, created_at desc);

-- 8. Private Host DMs
create table if not exists public.host_dms (
  id uuid primary key default gen_random_uuid(),
  session_id text not null,
  sender_handle text not null default 'Guest',
  from_role text not null default 'user',
  body text not null,
  created_at timestamptz not null default now()
);
create index if not exists idx_host_dms_session on public.host_dms (session_id, created_at asc);

-- 9. Safety reports (metadata only)
create table if not exists public.safety_reports (
  id uuid primary key default gen_random_uuid(),
  match_id uuid references public.matches(id) on delete set null,
  reason text not null,
  note text,
  created_at timestamptz not null default now()
);
create index if not exists idx_safety_reports_created on public.safety_reports (created_at desc);

-- 10. Blocked pairs (BLK-XXXX confirmation)
create table if not exists public.blocked_pairs (
  pair_key text primary key,
  created_at timestamptz not null default now()
);

-- Enable Row Level Security on all tables
alter table public.pool_profiles enable row level security;
alter table public.matches enable row level security;
alter table public.match_messages enable row level security;
alter table public.spotlight_requests enable row level security;
alter table public.verdicts enable row level security;
alter table public.suggestions enable row level security;
alter table public.shoutouts enable row level security;
alter table public.host_dms enable row level security;
alter table public.safety_reports enable row level security;
alter table public.blocked_pairs enable row level security;
