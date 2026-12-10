-- [Br]eaking [Pr]s — Personal Cloud Sync Table & Row Level Security
-- Paste into Supabase -> SQL Editor -> Run

create table if not exists public.user_vault (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_vault enable row level security;

drop policy if exists "Users can read own vault" on public.user_vault;
create policy "Users can read own vault"
  on public.user_vault for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own vault" on public.user_vault;
create policy "Users can insert own vault"
  on public.user_vault for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own vault" on public.user_vault;
create policy "Users can update own vault"
  on public.user_vault for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete own vault" on public.user_vault;
create policy "Users can delete own vault"
  on public.user_vault for delete
  using (auth.uid() = user_id);

create or replace function public.set_user_vault_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_user_vault_updated_at on public.user_vault;
create trigger trg_user_vault_updated_at
  before update on public.user_vault
  for each row execute function public.set_user_vault_updated_at();
