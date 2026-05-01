-- ════════════════════════════════════════════════════════════
-- 案序制作 waitlist · Supabase Schema
-- ════════════════════════════════════════════════════════════
-- 使用方式：
-- 1. 到 supabase.com 建立新 project（建議名稱：anxu）
-- 2. Project Settings → API 拿到：
--    - Project URL          → 貼到 index.html 的 SUPABASE_URL
--    - anon / public key    → 貼到 index.html 的 SUPABASE_ANON_KEY
-- 3. 在 SQL Editor 貼上整份檔案執行
-- 4. 之後查 lead 直接到 Table Editor → waitlist
-- ════════════════════════════════════════════════════════════

create extension if not exists "pgcrypto";

create table if not exists waitlist (
  id            uuid primary key default gen_random_uuid(),
  email         text not null,
  name          text not null,
  studio        text,
  plan_interest text,            -- STARTER / PRO / STUDIO / null
  note          text,
  source        text,            -- nav / hero / plan_starter / plan_pro / plan_studio / cta_bottom
  user_agent    text,
  referrer      text,
  created_at    timestamptz not null default now()
);

-- 同一個 email 只能登記一次（不分大小寫）
create unique index if not exists waitlist_email_unique
  on waitlist (lower(email));

-- ── RLS：匿名只能 INSERT，不能 SELECT/UPDATE/DELETE ──
alter table waitlist enable row level security;

drop policy if exists "anon_can_insert" on waitlist;
create policy "anon_can_insert" on waitlist
  for insert
  to anon
  with check (true);

-- 不為 anon 開啟 select / update / delete policy
-- 你（service_role / dashboard）依然能在 Table Editor 看到全部資料
