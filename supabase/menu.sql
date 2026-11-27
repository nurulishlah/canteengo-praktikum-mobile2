-- Example for a new, isolated teaching project. Review grants and policies
-- against your own security requirements before running it.
create table if not exists public.menu_items (
  id text primary key,
  name text not null,
  price integer not null,
  available boolean not null default true,
  image_url text,
  category text not null default 'food'
);
alter table public.menu_items enable row level security;
grant select on public.menu_items to anon, authenticated;
create policy "Public can read menu" on public.menu_items
  for select to anon, authenticated using (true);
