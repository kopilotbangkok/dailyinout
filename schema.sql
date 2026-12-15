-- Supabase > SQL Editor ထဲမှာ run ပါ
create table if not exists public.entries (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id bigint not null,
  d date not null,
  t text not null check (t in ('i','e')),
  c text not null,
  a numeric(14,2) not null check (a >= 0),
  n text not null default '',
  created_at timestamptz not null default now(),
  primary key (user_id, id)
);
create index if not exists entries_user_d on public.entries (user_id, d);

create table if not exists public.user_settings (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  cats jsonb not null
);

alter table public.entries enable row level security;
alter table public.user_settings enable row level security;

create policy "own entries" on public.entries for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own settings" on public.user_settings for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
