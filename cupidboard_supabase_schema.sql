-- 1. Table
create table if not exists public.suggestions (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  message text not null
);

-- 2. Message length check constraint (1 to 1000 chars, trimmed)
do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'suggestions_message_length_check'
      and conrelid = 'public.suggestions'::regclass
  ) then
    alter table public.suggestions
      add constraint suggestions_message_length_check
      check (char_length(btrim(message)) between 1 and 1000);
  end if;
end
$$;

-- 3. Enable Row Level Security
alter table public.suggestions enable row level security;

-- 4. Explicit privileges: anon can insert only (no read/update/delete)
revoke all on table public.suggestions from anon, authenticated;
grant insert on table public.suggestions to anon;

-- 5. RLS insert policy for anon
drop policy if exists allow_public_insert_suggestions on public.suggestions;
create policy allow_public_insert_suggestions
  on public.suggestions
  for insert
  to anon
  with check (char_length(btrim(message)) between 1 and 1000);
