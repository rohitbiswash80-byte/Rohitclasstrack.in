-- ClassTrack v2 schema. Run in Supabase SQL Editor. Review and test before use with real data.
create table public.classes (id uuid primary key default gen_random_uuid(), name text not null, created_at timestamptz default now());
create table public.students (id uuid primary key default gen_random_uuid(), name text not null, roll_number text not null, class_id uuid references public.classes(id) on delete set null, created_at timestamptz default now());
create table public.attendance (id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade, attendance_date date not null, status text not null check(status in ('present','absent','late')), created_at timestamptz default now(), unique(student_id,attendance_date));
create table public.marks (id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade, subject text not null, exam_name text not null, score numeric not null check(score>=0), max_score numeric not null check(max_score>0), created_at timestamptz default now());
-- Prototype RLS policies below allow authenticated users to access all rows.
-- For multi-institution production use, add institution_id and role-scoped policies before enabling real records.
alter table public.classes enable row level security; alter table public.students enable row level security; alter table public.attendance enable row level security; alter table public.marks enable row level security;
create policy "auth classes" on public.classes for all to authenticated using (true) with check (true);
create policy "auth students" on public.students for all to authenticated using (true) with check (true);
create policy "auth attendance" on public.attendance for all to authenticated using (true) with check (true);
create policy "auth marks" on public.marks for all to authenticated using (true) with check (true);
