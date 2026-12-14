-- Fewdays shared database starter. Run in Supabase SQL Editor.
create table if not exists public.admins (user_id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.lectures (id uuid primary key default gen_random_uuid(), title text not null, exam text not null, subject text, url text not null, description text, created_by uuid references auth.users(id), created_at timestamptz not null default now());
create table if not exists public.quizzes (id uuid primary key default gen_random_uuid(), title text not null, exam text not null, created_by uuid references auth.users(id), created_at timestamptz not null default now());
create table if not exists public.questions (id uuid primary key default gen_random_uuid(), quiz_id uuid not null references public.quizzes(id) on delete cascade, text text not null, options jsonb not null, correct integer not null check(correct between 0 and 3), explanation text, created_by uuid references auth.users(id), created_at timestamptz not null default now());
create table if not exists public.resources (id uuid primary key default gen_random_uuid(), title text not null, exam text not null, url text not null, description text, created_by uuid references auth.users(id), created_at timestamptz not null default now());

alter table public.admins enable row level security;
alter table public.lectures enable row level security;
alter table public.quizzes enable row level security;
alter table public.questions enable row level security;
alter table public.resources enable row level security;

-- Public can view published content. Admins can manage it.
create policy "admins read admins" on public.admins for select to authenticated using (user_id=auth.uid());
create policy "public read lectures" on public.lectures for select to anon,authenticated using (true);
create policy "admin manage lectures" on public.lectures for all to authenticated using (exists(select 1 from public.admins a where a.user_id=auth.uid())) with check (exists(select 1 from public.admins a where a.user_id=auth.uid()));
create policy "public read quizzes" on public.quizzes for select to anon,authenticated using (true);
create policy "admin manage quizzes" on public.quizzes for all to authenticated using (exists(select 1 from public.admins a where a.user_id=auth.uid())) with check (exists(select 1 from public.admins a where a.user_id=auth.uid()));
create policy "public read questions" on public.questions for select to anon,authenticated using (true);
create policy "admin manage questions" on public.questions for all to authenticated using (exists(select 1 from public.admins a where a.user_id=auth.uid())) with check (exists(select 1 from public.admins a where a.user_id=auth.uid()));
create policy "public read resources" on public.resources for select to anon,authenticated using (true);
create policy "admin manage resources" on public.resources for all to authenticated using (exists(select 1 from public.admins a where a.user_id=auth.uid())) with check (exists(select 1 from public.admins a where a.user_id=auth.uid()));

-- After creating your admin user in Authentication > Users, replace the email below
-- and run this statement. It grants admin role to the matching account.
-- insert into public.admins(user_id) select id from auth.users where email='YOUR_ADMIN_EMAIL';
