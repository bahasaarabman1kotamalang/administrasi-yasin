-- Administrasi Yasin: database satu akun untuk semua perangkat
-- Jalankan seluruh skrip ini di Supabase Dashboard > SQL Editor.

create table if not exists public.app_data (
  id integer primary key check (id = 1),
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.app_data enable row level security;

-- Hapus policy dengan nama yang sama agar skrip dapat dijalankan ulang.
drop policy if exists "Authenticated users can read app data" on public.app_data;
drop policy if exists "Authenticated users can insert app data" on public.app_data;
drop policy if exists "Authenticated users can update app data" on public.app_data;
drop policy if exists "Authenticated users can delete app data" on public.app_data;

create policy "Authenticated users can read app data"
on public.app_data for select
to authenticated
using (true);

create policy "Authenticated users can insert app data"
on public.app_data for insert
to authenticated
with check (true);

create policy "Authenticated users can update app data"
on public.app_data for update
to authenticated
using (true)
with check (true);

create policy "Authenticated users can delete app data"
on public.app_data for delete
to authenticated
using (true);

grant select, insert, update, delete on public.app_data to authenticated;

-- Aktifkan Realtime untuk sinkronisasi perubahan antarpiranti.
do $$
begin
  alter publication supabase_realtime add table public.app_data;
exception
  when duplicate_object then null;
  when undefined_object then
    raise notice 'Publication supabase_realtime belum tersedia. Aktifkan Realtime untuk app_data melalui Dashboard Supabase.';
end $$;
