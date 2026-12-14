-- 在 Supabase 控制台左侧点击 SQL Editor -> New Query，粘贴以下全部内容并点击 Run 执行

create table if not exists public.user_habit_states (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 开启行级权限隔离（RLS），确保每个注册账号只能读写自己的数据
alter table public.user_habit_states enable row level security;

create policy "Users can read own habit state"
  on public.user_habit_states
  for select
  using (auth.uid() = user_id);

create policy "Users can insert own habit state"
  on public.user_habit_states
  for insert
  with check (auth.uid() = user_id);

create policy "Users can update own habit state"
  on public.user_habit_states
  for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
