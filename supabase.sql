-- À coller dans Supabase : SQL Editor, puis New query, puis Run.
-- Une ligne par personne, lisible et modifiable uniquement par son propriétaire.

create table if not exists public.budgets (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.budgets enable row level security;

create policy "budget lecture perso" on public.budgets
  for select using (auth.uid() = user_id);

create policy "budget creation perso" on public.budgets
  for insert with check (auth.uid() = user_id);

create policy "budget mise a jour perso" on public.budgets
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "budget suppression perso" on public.budgets
  for delete using (auth.uid() = user_id);
