
-- Change the shared host passcode without creating a separate Supabase Auth account.
create or replace function public.cupidboard_host_change_passcode(
  p_current_passcode text,
  p_new_passcode text
)
returns boolean
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  stored_hash text;
begin
  if p_new_passcode is null or length(p_new_passcode) < 4 then
    raise exception 'New passcode must contain at least 4 characters';
  end if;

  select passcode_hash into stored_hash
  from public.cupidboard_host_config
  where config_key = 'main'
  for update;

  if stored_hash is null or p_current_passcode is null
     or stored_hash <> extensions.crypt(p_current_passcode, stored_hash) then
    raise exception 'Invalid current host passcode' using errcode = '28000';
  end if;

  update public.cupidboard_host_config
     set passcode_hash = extensions.crypt(p_new_passcode, extensions.gen_salt('bf')),
         updated_at = now()
   where config_key = 'main';

  return true;
end;
$$;

revoke all on function public.cupidboard_host_list_profiles(text) from public;
revoke all on function public.cupidboard_host_change_passcode(text, text) from public;
grant execute on function public.cupidboard_host_list_profiles(text) to anon, authenticated;
grant execute on function public.cupidboard_host_change_passcode(text, text) to anon, authenticated;

-- PostgREST schema cache refresh
notify pgrst, 'reload schema';
