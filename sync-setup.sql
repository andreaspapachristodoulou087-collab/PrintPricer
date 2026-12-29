-- Run once in your Supabase project (SQL Editor > New query > Run).
-- Makes one private record per signed-in person for Print Pricer's sync.
create table if not exists public.pricer_data (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.pricer_data enable row level security;
drop policy if exists "Own data only" on public.pricer_data;
create policy "Own data only" on public.pricer_data for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select, insert, update on public.pricer_data to authenticated;
