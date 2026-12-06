-- NotaKu POS v0.3.0 — Supabase schema
-- Jalankan seluruh SQL ini di Supabase Dashboard > SQL Editor.
-- RLS mengisolasi data antar toko. Jangan menonaktifkan RLS.

create extension if not exists pgcrypto;

create table if not exists public.notaku_stores (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 120),
  owner_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.notaku_store_members (
  store_id uuid not null references public.notaku_stores(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null check (role in ('owner','cashier')),
  joined_at timestamptz not null default now(),
  primary key (store_id,user_id)
);

create table if not exists public.notaku_store_invites (
  id uuid primary key default gen_random_uuid(),
  store_id uuid not null references public.notaku_stores(id) on delete cascade,
  invite_code text not null unique,
  created_by uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  used_at timestamptz,
  used_by uuid references auth.users(id) on delete set null
);

create table if not exists public.notaku_store_data (
  store_id uuid primary key references public.notaku_stores(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);

alter table public.notaku_stores enable row level security;
alter table public.notaku_store_members enable row level security;
alter table public.notaku_store_invites enable row level security;
alter table public.notaku_store_data enable row level security;

create policy "members can read their store" on public.notaku_stores
for select to authenticated using (
  exists (select 1 from public.notaku_store_members m where m.store_id=id and m.user_id=auth.uid())
);

create policy "users can read own memberships" on public.notaku_store_members
for select to authenticated using (user_id=auth.uid());

create policy "owners can read invites" on public.notaku_store_invites
for select to authenticated using (
  exists (select 1 from public.notaku_store_members m where m.store_id=notaku_store_invites.store_id and m.user_id=auth.uid() and m.role='owner')
);

create policy "members can read shared data" on public.notaku_store_data
for select to authenticated using (
  exists (select 1 from public.notaku_store_members m where m.store_id=notaku_store_data.store_id and m.user_id=auth.uid())
);
create policy "members can create shared data" on public.notaku_store_data
for insert to authenticated with check (
  exists (select 1 from public.notaku_store_members m where m.store_id=notaku_store_data.store_id and m.user_id=auth.uid())
);
create policy "members can update shared data" on public.notaku_store_data
for update to authenticated using (
  exists (select 1 from public.notaku_store_members m where m.store_id=notaku_store_data.store_id and m.user_id=auth.uid())
) with check (
  exists (select 1 from public.notaku_store_members m where m.store_id=notaku_store_data.store_id and m.user_id=auth.uid())
);

create or replace function public.notaku_create_store(p_store_name text)
returns uuid language plpgsql security definer set search_path=public as $$
declare v_store_id uuid;
begin
  if auth.uid() is null then raise exception 'Harus masuk terlebih dahulu'; end if;
  if exists(select 1 from public.notaku_store_members where user_id=auth.uid()) then raise exception 'Akun sudah terhubung ke toko'; end if;
  if p_store_name is null or length(trim(p_store_name))=0 then raise exception 'Nama toko wajib diisi'; end if;
  insert into public.notaku_stores(name,owner_id) values(left(trim(p_store_name),120),auth.uid()) returning id into v_store_id;
  insert into public.notaku_store_members(store_id,user_id,role) values(v_store_id,auth.uid(),'owner');
  insert into public.notaku_store_data(store_id,payload,updated_by) values(v_store_id,'{}'::jsonb,auth.uid());
  return v_store_id;
end; $$;

create or replace function public.notaku_create_invite()
returns text language plpgsql security definer set search_path=public as $$
declare v_store_id uuid; v_code text;
begin
  select store_id into v_store_id from public.notaku_store_members where user_id=auth.uid() and role='owner' limit 1;
  if v_store_id is null then raise exception 'Hanya pemilik toko yang dapat membuat undangan'; end if;
  v_code := upper(encode(gen_random_bytes(5),'hex'));
  insert into public.notaku_store_invites(store_id,invite_code,created_by) values(v_store_id,v_code,auth.uid());
  return v_code;
end; $$;

create or replace function public.notaku_join_store(p_invite_code text)
returns uuid language plpgsql security definer set search_path=public as $$
declare v_invite public.notaku_store_invites%rowtype;
begin
  if auth.uid() is null then raise exception 'Harus masuk terlebih dahulu'; end if;
  if exists(select 1 from public.notaku_store_members where user_id=auth.uid()) then raise exception 'Akun sudah terhubung ke toko'; end if;
  select * into v_invite from public.notaku_store_invites where invite_code=upper(trim(p_invite_code)) and used_at is null for update;
  if not found then raise exception 'Kode undangan tidak valid atau sudah digunakan'; end if;
  insert into public.notaku_store_members(store_id,user_id,role) values(v_invite.store_id,auth.uid(),'cashier');
  update public.notaku_store_invites set used_at=now(),used_by=auth.uid() where id=v_invite.id;
  return v_invite.store_id;
end; $$;

revoke all on function public.notaku_create_store(text) from public;
revoke all on function public.notaku_create_invite() from public;
revoke all on function public.notaku_join_store(text) from public;
grant execute on function public.notaku_create_store(text) to authenticated;
grant execute on function public.notaku_create_invite() to authenticated;
grant execute on function public.notaku_join_store(text) to authenticated;

grant select on public.notaku_stores, public.notaku_store_members, public.notaku_store_invites, public.notaku_store_data to authenticated;
grant insert, update on public.notaku_store_data to authenticated;

-- Realtime: aktifkan publikasi tabel data toko melalui Dashboard > Database > Replication
-- atau jalankan (jika belum menjadi anggota publikasi):
-- alter publication supabase_realtime add table public.notaku_store_data;
