create table public.records(
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users on delete cascade,
 kind text not null, data jsonb not null default '{}',
 created_at timestamptz not null default now());
alter table public.records enable row level security;
revoke all on public.records from anon;
grant select,insert,update,delete on public.records to authenticated;
create policy own on public.records for all to authenticated
 using (auth.uid()=user_id) with check (auth.uid()=user_id);
insert into storage.buckets(id,name,public) values('photos','photos',false);
create policy own_photos on storage.objects for all to authenticated
 using (bucket_id='photos' and (storage.foldername(name))[1]=auth.uid()::text)
 with check (bucket_id='photos' and (storage.foldername(name))[1]=auth.uid()::text);
