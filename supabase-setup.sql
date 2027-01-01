-- Pink Móveis Gestão: tabela única de dados do aplicativo
create table if not exists public.pink_app_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"sales":[],"clients":[],"expenses":[],"ads":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.pink_app_data enable row level security;

drop policy if exists "Usuário acessa somente seus dados Pink" on public.pink_app_data;
create policy "Usuário acessa somente seus dados Pink"
on public.pink_app_data
for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

grant select, insert, update on public.pink_app_data to authenticated;
