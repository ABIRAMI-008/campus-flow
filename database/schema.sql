-- CampusFlow database schema (Supabase / PostgreSQL)
-- Run this in the Supabase SQL editor once the project is created (Step 5).
-- Uses Supabase's built-in auth.users table as the source of identity;
-- "profiles" extends it with app-specific fields and role.

create extension if not exists "uuid-ossp";

-- ============ Core: Users & Org structure ============

create type user_role as enum ('student', 'faculty', 'admin');

create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  role user_role not null default 'student',
  department_id uuid,
  avatar_url text,
  is_approved boolean default true,
  created_at timestamptz default now()
);

create table departments (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  code text unique not null,
  created_at timestamptz default now()
);

alter table profiles
  add constraint fk_profiles_department
  foreign key (department_id) references departments(id) on delete set null;

create table courses (
  id uuid primary key default uuid_generate_v4(),
  department_id uuid references departments(id) on delete cascade,
  name text not null,
  code text not null,
  created_at timestamptz default now()
);

create table subjects (
  id uuid primary key default uuid_generate_v4(),
  course_id uuid references courses(id) on delete cascade,
  name text not null,
  code text not null,
  faculty_id uuid references profiles(id),
  created_at timestamptz default now()
);

-- ============ Resources & Assignments ============

create table resources (
  id uuid primary key default uuid_generate_v4(),
  subject_id uuid references subjects(id) on delete cascade,
  uploaded_by uuid references profiles(id),
  title text not null,
  file_url text not null,
  file_type text, -- pdf, ppt, docx, video
  is_approved boolean default false,
  created_at timestamptz default now()
);

create table assignments (
  id uuid primary key default uuid_generate_v4(),
  subject_id uuid references subjects(id) on delete cascade,
  faculty_id uuid references profiles(id),
  title text not null,
  description text,
  due_date timestamptz,
  attachment_url text,
  created_at timestamptz default now()
);

create table submissions (
  id uuid primary key default uuid_generate_v4(),
  assignment_id uuid references assignments(id) on delete cascade,
  student_id uuid references profiles(id) on delete cascade,
  file_url text not null,
  marks numeric,
  feedback text,
  submitted_at timestamptz default now(),
  graded_at timestamptz
);

-- ============ Attendance & Timetable ============

create table attendance (
  id uuid primary key default uuid_generate_v4(),
  subject_id uuid references subjects(id) on delete cascade,
  student_id uuid references profiles(id) on delete cascade,
  date date not null,
  present boolean not null default false,
  marked_by uuid references profiles(id)
);

create table timetable_slots (
  id uuid primary key default uuid_generate_v4(),
  subject_id uuid references subjects(id) on delete cascade,
  day_of_week smallint not null, -- 0=Sunday .. 6=Saturday
  start_time time not null,
  end_time time not null,
  room text
);

-- ============ Events ============

create table events (
  id uuid primary key default uuid_generate_v4(),
  created_by uuid references profiles(id),
  title text not null,
  description text,
  venue text,
  starts_at timestamptz not null,
  ends_at timestamptz,
  created_at timestamptz default now()
);

create table event_registrations (
  id uuid primary key default uuid_generate_v4(),
  event_id uuid references events(id) on delete cascade,
  student_id uuid references profiles(id) on delete cascade,
  registered_at timestamptz default now(),
  unique (event_id, student_id)
);

-- ============ Study Groups & Messaging ============

create table study_groups (
  id uuid primary key default uuid_generate_v4(),
  subject_id uuid references subjects(id),
  name text not null,
  created_by uuid references profiles(id),
  created_at timestamptz default now()
);

create table study_group_members (
  id uuid primary key default uuid_generate_v4(),
  group_id uuid references study_groups(id) on delete cascade,
  student_id uuid references profiles(id) on delete cascade,
  joined_at timestamptz default now(),
  unique (group_id, student_id)
);

create table messages (
  id uuid primary key default uuid_generate_v4(),
  group_id uuid references study_groups(id) on delete cascade,
  sender_id uuid references profiles(id),
  content text not null,
  created_at timestamptz default now()
);

-- ============ Lost & Found ============

create type lost_found_type as enum ('lost', 'found');

create table lost_found (
  id uuid primary key default uuid_generate_v4(),
  posted_by uuid references profiles(id),
  type lost_found_type not null,
  category text,
  item_name text not null,
  description text,
  location text,
  image_url text,
  resolved boolean default false,
  created_at timestamptz default now()
);

-- ============ Notifications ============

create table notifications (
  id uuid primary key default uuid_generate_v4(),
  recipient_id uuid references profiles(id) on delete cascade,
  title text not null,
  body text,
  is_read boolean default false,
  created_at timestamptz default now()
);

-- ============ Indexes ============

create index idx_resources_subject on resources(subject_id);
create index idx_assignments_subject on assignments(subject_id);
create index idx_attendance_student on attendance(student_id);
create index idx_notifications_recipient on notifications(recipient_id);
create index idx_messages_group on messages(group_id);
