-- ============================================================
-- 厦门行程同步版 · Supabase 初始化脚本
-- 用法：Supabase 项目左侧菜单 → SQL Editor → New query →
--       把这个文件全部内容贴进去 → 点 Run。只需跑一次。
-- ============================================================

-- 1) 建表：整份 App 状态（行程/穿搭/开销/汇率/任务）存成一行 JSON。
--    三个人共用同一行，谁改了其他人实时收到。
create table if not exists public.trip_state (
  id         text primary key,                 -- 行 id，固定 'xiamen-2027'
  data       jsonb not null default '{}'::jsonb, -- 整份 App 状态
  updated_at timestamptz not null default now()  -- 最后更新时间
);

-- 2) 给 anon 角色表权限（新版 Supabase 建表后默认不给，必须显式 grant，
--    否则网页会报 permission denied / 42501）。
grant select, insert, update on public.trip_state to anon;
grant select, insert, update on public.trip_state to authenticated;

-- 3) 打开行级安全（RLS）：不开的话任何人都能乱改，必须开。
alter table public.trip_state enable row level security;

-- 3) 政策：允许 anon（网页里用的 anon key）读、新增、更新这一张表。
--    这是「单行共享文档」App 的常见做法：链接+口令只发给同行三人。
--    注意：拿到 anon key 的人理论上能读写这行数据，所以链接别公开转发；
--    想更严可以之后改成 Supabase Auth 登录 + 按用户限制政策。
drop policy if exists "anon can read trip_state"   on public.trip_state;
drop policy if exists "anon can insert trip_state" on public.trip_state;
drop policy if exists "anon can update trip_state" on public.trip_state;

create policy "anon can read trip_state"
  on public.trip_state for select
  to anon
  using (true);

create policy "anon can insert trip_state"
  on public.trip_state for insert
  to anon
  with check (true);

create policy "anon can update trip_state"
  on public.trip_state for update
  to anon
  using (true)
  with check (true);

-- 4) 开启实时推送（Realtime）：有人改了，其他人的手机立刻收到更新。
--    如果这句报错说 publication 已包含该表，忽略即可（说明已开启）。
alter publication supabase_realtime add table public.trip_state;

-- 完成。回到网页填好 config.js，打开链接就能三人同步了。
