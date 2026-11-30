-- Kurikulum SD: private KSP drafts per authenticated user
-- Run in Supabase SQL Editor after creating a Supabase project.
create table if not exists public.ksp_drafts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  school_name text not null default '',
  title text not null default 'Draf KSP SD',
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists ksp_drafts_user_updated_idx
  on public.ksp_drafts(user_id, updated_at desc);
alter table public.ksp_drafts enable row level security;
drop policy if exists "Users read own KSP drafts" on public.ksp_drafts;
create policy "Users read own KSP drafts" on public.ksp_drafts
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users insert own KSP drafts" on public.ksp_drafts;
create policy "Users insert own KSP drafts" on public.ksp_drafts
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users update own KSP drafts" on public.ksp_drafts;
create policy "Users update own KSP drafts" on public.ksp_drafts
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users delete own KSP drafts" on public.ksp_drafts;
create policy "Users delete own KSP drafts" on public.ksp_drafts
  for delete to authenticated using (auth.uid() = user_id);
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$ begin new.updated_at = now(); return new; end; $$;
drop trigger if exists set_ksp_drafts_updated_at on public.ksp_drafts;
create trigger set_ksp_drafts_updated_at before update on public.ksp_drafts
for each row execute function public.set_updated_at();

-- Data API grants: authenticated users only; RLS policies restrict rows to auth.uid().
revoke all on table public.ksp_drafts from anon, authenticated;
grant select, insert, update, delete on table public.ksp_drafts to authenticated;
