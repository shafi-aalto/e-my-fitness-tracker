-- My Fitness Tracker: private cloud backup table
-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.fitness_backups (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.fitness_backups enable row level security;

revoke all on table public.fitness_backups from anon, authenticated;
grant select, insert, update, delete on table public.fitness_backups to authenticated;

drop policy if exists "Users can read their own fitness backup" on public.fitness_backups;
create policy "Users can read their own fitness backup"
  on public.fitness_backups for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can create their own fitness backup" on public.fitness_backups;
create policy "Users can create their own fitness backup"
  on public.fitness_backups for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own fitness backup" on public.fitness_backups;
create policy "Users can update their own fitness backup"
  on public.fitness_backups for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete their own fitness backup" on public.fitness_backups;
create policy "Users can delete their own fitness backup"
  on public.fitness_backups for delete
  to authenticated
  using ((select auth.uid()) = user_id);
