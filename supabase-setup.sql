-- Orbi account setup. Paste this into Supabase → SQL Editor → New query → Run.

-- 1) One private table for everything you save in Orbi
create table if not exists public.items (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  col text not null,
  id text not null,
  data jsonb,
  updated bigint not null default 0,
  deleted boolean not null default false,
  primary key (user_id, col, id)
);
alter table public.items enable row level security;

drop policy if exists "own items read" on public.items;
drop policy if exists "own items add" on public.items;
drop policy if exists "own items change" on public.items;
drop policy if exists "own items remove" on public.items;
create policy "own items read" on public.items for select to authenticated using (auth.uid() = user_id);
create policy "own items add" on public.items for insert to authenticated with check (auth.uid() = user_id);
create policy "own items change" on public.items for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own items remove" on public.items for delete to authenticated using (auth.uid() = user_id);

-- live updates between your devices
do $$ begin
  alter publication supabase_realtime add table public.items;
exception when duplicate_object then null; end $$;

-- 2) Private storage for your photos, videos and files
insert into storage.buckets (id, name, public) values ('files', 'files', false)
on conflict (id) do nothing;

drop policy if exists "own files read" on storage.objects;
drop policy if exists "own files add" on storage.objects;
drop policy if exists "own files change" on storage.objects;
drop policy if exists "own files remove" on storage.objects;
create policy "own files read" on storage.objects for select to authenticated using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files add" on storage.objects for insert to authenticated with check (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files change" on storage.objects for update to authenticated using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files remove" on storage.objects for delete to authenticated using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
