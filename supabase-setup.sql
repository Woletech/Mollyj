-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null default 'Company News',
  body text not null,
  image_url text,
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.posts enable row level security;
drop policy if exists "Anyone can read published posts" on public.posts;
create policy "Anyone can read published posts" on public.posts for select using (published = true or (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
drop policy if exists "Admins can insert posts" on public.posts;
create policy "Admins can insert posts" on public.posts for insert to authenticated with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
drop policy if exists "Admins can update posts" on public.posts;
create policy "Admins can update posts" on public.posts for update to authenticated using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin') with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
drop policy if exists "Admins can delete posts" on public.posts;
create policy "Admins can delete posts" on public.posts for delete to authenticated using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('post-images','post-images',true,5242880,array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do nothing;
drop policy if exists "Public can view post images" on storage.objects;
create policy "Public can view post images" on storage.objects for select using (bucket_id = 'post-images');
drop policy if exists "Admins can upload post images" on storage.objects;
create policy "Admins can upload post images" on storage.objects for insert to authenticated with check (bucket_id = 'post-images' and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
drop policy if exists "Admins can update post images" on storage.objects;
create policy "Admins can update post images" on storage.objects for update to authenticated using (bucket_id = 'post-images' and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin') with check (bucket_id = 'post-images' and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
drop policy if exists "Admins can delete post images" on storage.objects;
create policy "Admins can delete post images" on storage.objects for delete to authenticated using (bucket_id = 'post-images' and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

-- After creating your admin user in Supabase Authentication > Users,
-- set its app_metadata role to admin using the Supabase dashboard/user management
-- or a trusted server-side admin process. Never put the service_role key in website files.
