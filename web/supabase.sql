-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists public.docs (
  path text primary key,
  col text not null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create index if not exists docs_col_idx on public.docs (col);
alter table public.docs enable row level security;
drop policy if exists "team access" on public.docs;
create policy "team access" on public.docs for all to authenticated using (true) with check (true);
