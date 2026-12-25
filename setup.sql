create table if not exists public.pano_settings (id integer primary key check(id=1), settings jsonb not null);
alter table public.pano_settings enable row level security;
insert into public.pano_settings values (1,'{"mA":910,"mS":928,"gA":0,"gS":-5,"aA":0,"aS":0,"cA":0,"cS":-5}') on conflict(id) do nothing;
