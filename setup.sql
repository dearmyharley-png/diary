-- Run in the new Supabase project's SQL Editor.
create table if not exists public.diary_entries (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 content text not null,
 created_at timestamptz not null default now()
);
create index if not exists diary_entries_user_created_idx on public.diary_entries(user_id, created_at desc);
alter table public.diary_entries enable row level security;
revoke all on public.diary_entries from anon;
grant select, insert, update, delete on public.diary_entries to authenticated;
drop policy if exists diary_owner on public.diary_entries;
create policy diary_owner on public.diary_entries for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
