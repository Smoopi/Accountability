-- Run this in your Supabase project's SQL Editor
-- (supabase.com → your project → SQL Editor → New query)

create table tasks (
  id text primary key,
  title text not null,
  notes text default '',
  due_date text default '',
  due_time text default '',
  consequence text default '',
  done boolean default false,
  created_at timestamptz default now()
);

-- Allow all operations (this is a personal app)
alter table tasks enable row level security;
create policy "Allow all" on tasks for all using (true) with check (true);
