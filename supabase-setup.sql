-- Einmalig im Supabase SQL Editor ausfuehren
create table if not exists kb (
  hh text not null,
  id text not null,
  v jsonb,
  del boolean not null default false,
  u bigint,
  primary key (hh, id)
);
alter table kb enable row level security;  -- ohne Policies: kein direkter Tabellenzugriff

create or replace function kb_get(p_hh text) returns setof kb
language sql security definer set search_path = public as
$$ select * from kb where hh = p_hh $$;

create or replace function kb_put(p_hh text, p_rows jsonb) returns void
language plpgsql security definer set search_path = public as
$$
begin
  if length(p_hh) <> 64 then raise exception 'bad household'; end if;
  if jsonb_array_length(p_rows) > 200 then raise exception 'too many rows'; end if;
  insert into kb (hh, id, v, del, u)
  select p_hh, r->>'id', r->'v', coalesce((r->>'del')::boolean, false), (r->>'u')::bigint
  from jsonb_array_elements(p_rows) r
  on conflict (hh, id) do update
    set v = excluded.v, del = excluded.del, u = excluded.u;
end
$$;

revoke all on function kb_get(text) from public;
revoke all on function kb_put(text, jsonb) from public;
grant execute on function kb_get(text) to anon;
grant execute on function kb_put(text, jsonb) to anon;
