-- Plainora Initial PostgreSQL Schema & Row Level Security (Supabase)
create extension if not exists "uuid-ossp";

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  preferred_language text default 'en' check (preferred_language in ('en', 'ta')),
  role text default 'citizen' check (role in ('citizen', 'admin')),
  created_at timestamptz default now()
);

create table if not exists public.categories (
  id text primary key,
  name_en text not null,
  name_ta text not null,
  icon_name text not null
);

create table if not exists public.notices (
  id uuid primary key default uuid_generate_v4(),
  title_en text not null,
  title_ta text not null,
  department text not null,
  category_id text references public.categories(id),
  location text not null,
  source_url text not null,
  pdf_url text,
  raw_text text not null,
  summary_en text,
  summary_ta text,
  is_verified boolean default false,
  published_at timestamptz default now(),
  deadline timestamptz,
  search_vector tsvector generated always as (
    to_tsvector('english', coalesce(title_en, '') || ' ' || coalesce(department, '') || ' ' || coalesce(raw_text, ''))
  ) stored
);

create index if not exists idx_notices_search on public.notices using gin(search_vector);

create table if not exists public.bookmarks (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  notice_id uuid references public.notices(id) on delete cascade not null,
  created_at timestamptz default now(),
  unique(user_id, notice_id)
);

create table if not exists public.checklists (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  notice_id uuid references public.notices(id) on delete set null,
  title text not null,
  priority text default 'medium',
  due_date timestamptz,
  is_completed boolean default false,
  created_at timestamptz default now()
);

create table if not exists public.documents (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  category text not null,
  storage_path text not null,
  expiry_date timestamptz,
  created_at timestamptz default now()
);

alter table public.profiles enable row level security;
alter table public.notices enable row level security;
alter table public.bookmarks enable row level security;
alter table public.checklists enable row level security;
alter table public.documents enable row level security;

create policy "Public notices are readable by everyone"
  on public.notices for select using (true);

create policy "Users manage own profile"
  on public.profiles for all using (auth.uid() = id);

create policy "Users manage own bookmarks"
  on public.bookmarks for all using (auth.uid() = user_id);

create policy "Users manage own checklists"
  on public.checklists for all using (auth.uid() = user_id);

create policy "Users manage own documents"
  on public.documents for all using (auth.uid() = user_id);
