-- ARC V7 starter schema. Apply only after configuring a Supabase project.
create table if not exists public.arc_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'ARC Member',
  created_at timestamptz not null default now()
);
create table if not exists public.arc_leaderboard_entries (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  xp integer not null default 0 check (xp >= 0),
  updated_at timestamptz not null default now()
);
alter table public.arc_profiles enable row level security;
alter table public.arc_leaderboard_entries enable row level security;
create policy "profiles readable by authenticated users" on public.arc_profiles for select to authenticated using (true);
create policy "profile owner can update own profile" on public.arc_profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
create policy "leaderboard readable by authenticated users" on public.arc_leaderboard_entries for select to authenticated using (true);
create policy "users can insert own leaderboard row" on public.arc_leaderboard_entries for insert to authenticated with check (auth.uid() = user_id);
create policy "users can update own leaderboard row" on public.arc_leaderboard_entries for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
