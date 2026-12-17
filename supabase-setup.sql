-- Выполните в Supabase → SQL Editor → New query → Run.
-- Безопасно повторно запускать: политики пересоздаются, Realtime добавляется при необходимости.

create table if not exists public.queue_entries (
  id bigint generated always as identity primary key,
  name text not null check (char_length(trim(name)) between 1 and 50),
  created_at timestamptz not null default now()
);

alter table public.queue_entries enable row level security;

grant usage on schema public to anon, authenticated;
grant select, insert, delete on public.queue_entries to anon, authenticated;
grant usage, select on sequence public.queue_entries_id_seq to anon, authenticated;

drop policy if exists "Anyone can read queue" on public.queue_entries;
create policy "Anyone can read queue"
on public.queue_entries for select
to anon, authenticated
using (true);

drop policy if exists "Anyone can join queue" on public.queue_entries;
create policy "Anyone can join queue"
on public.queue_entries for insert
to anon, authenticated
with check (char_length(trim(name)) between 1 and 50);

drop policy if exists "Anyone can remove queue entries" on public.queue_entries;
create policy "Anyone can remove queue entries"
on public.queue_entries for delete
to anon, authenticated
using (true);

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'queue_entries'
  ) then
    alter publication supabase_realtime add table public.queue_entries;
  end if;
end $$;
