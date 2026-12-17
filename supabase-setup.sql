-- Выполните этот SQL в Supabase: SQL Editor → New query → Run
create table if not exists public.queue_entries (
  id bigint generated always as identity primary key,
  name text not null check (char_length(trim(name)) between 1 and 50),
  created_at timestamptz not null default now()
);

alter table public.queue_entries enable row level security;

-- Посетители могут видеть очередь и добавлять себя.
create policy "Anyone can read queue"
on public.queue_entries for select
to anon, authenticated
using (true);

create policy "Anyone can join queue"
on public.queue_entries for insert
to anon, authenticated
with check (char_length(trim(name)) between 1 and 50);

-- Включите Realtime для таблицы:
alter publication supabase_realtime add table public.queue_entries;
