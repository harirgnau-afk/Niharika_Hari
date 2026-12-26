-- Run this entire script in Supabase Dashboard > SQL Editor.
-- Replace owner@example.com below with the exact email you will use to sign in.

create table if not exists public.site_content (
  id text primary key,
  content jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.site_content enable row level security;
drop policy if exists "Public can read birthday site" on public.site_content;
drop policy if exists "Only owner can write birthday site" on public.site_content;
create policy "Public can read birthday site"
  on public.site_content for select using (true);
create policy "Only owner can write birthday site"
  on public.site_content for all to authenticated
  using (lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com'))
  with check (lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com'));

-- Public bucket means visitors can display photos; upload/replace is owner-only.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('birthday-photos', 'birthday-photos', true, 8388608,
        array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public=true, file_size_limit=8388608,
  allowed_mime_types=array['image/jpeg','image/png','image/webp','image/gif'];

drop policy if exists "Public can view birthday photos" on storage.objects;
drop policy if exists "Only owner can upload birthday photos" on storage.objects;
drop policy if exists "Only owner can update birthday photos" on storage.objects;
drop policy if exists "Only owner can delete birthday photos" on storage.objects;
create policy "Public can view birthday photos" on storage.objects
  for select using (bucket_id = 'birthday-photos');
create policy "Only owner can upload birthday photos" on storage.objects
  for insert to authenticated with check (
    bucket_id = 'birthday-photos' and
    lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com')
  );
create policy "Only owner can update birthday photos" on storage.objects
  for update to authenticated using (
    bucket_id = 'birthday-photos' and
    lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com')
  ) with check (
    bucket_id = 'birthday-photos' and
    lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com')
  );
create policy "Only owner can delete birthday photos" on storage.objects
  for delete to authenticated using (
    bucket_id = 'birthday-photos' and
    lower(coalesce(auth.jwt() ->> 'email','')) = lower('harirgnau@gmail.com')
  );
