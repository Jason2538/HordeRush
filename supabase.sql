-- Horde Rush (web) — Supabase SQL Editor에 그대로 붙여넣고 Run 하세요.
-- 여러 번 실행해도 안전합니다.

-- 1) 클라우드 세이브 테이블: 유저 1명당 1줄
create table if not exists public.saves (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  nickname   text,
  max_level  integer not null default 1,
  data       jsonb   not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 2) RLS: 자기 세이브만 읽고/쓰고/지울 수 있음
alter table public.saves enable row level security;

drop policy if exists "saves_select_own" on public.saves;
drop policy if exists "saves_insert_own" on public.saves;
drop policy if exists "saves_update_own" on public.saves;
drop policy if exists "saves_delete_own" on public.saves;

create policy "saves_select_own" on public.saves
  for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "saves_insert_own" on public.saves
  for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "saves_update_own" on public.saves
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "saves_delete_own" on public.saves
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- 3) 권한 (anon은 접근 불가, 로그인 유저만)
revoke all on public.saves from anon;
grant select, insert, update, delete on public.saves to authenticated;

-- 4) updated_at 자동 갱신
create or replace function public.touch_updated_at()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists saves_touch on public.saves;
create trigger saves_touch before update on public.saves
  for each row execute function public.touch_updated_at();
