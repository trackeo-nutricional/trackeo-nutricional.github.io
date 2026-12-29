-- Trackeo nutricional: tabla única de datos por usuario.
-- Pégalo en Supabase → SQL Editor → New query → Run.

create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users on delete cascade,
  path       text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, path)
);

alter table public.docs enable row level security;

-- Cada persona solo puede leer y escribir sus propios datos.
drop policy if exists "docs_own_select" on public.docs;
drop policy if exists "docs_own_insert" on public.docs;
drop policy if exists "docs_own_update" on public.docs;
drop policy if exists "docs_own_delete" on public.docs;
create policy "docs_own_select" on public.docs for select using (auth.uid() = user_id);
create policy "docs_own_insert" on public.docs for insert with check (auth.uid() = user_id);
create policy "docs_own_update" on public.docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "docs_own_delete" on public.docs for delete using (auth.uid() = user_id);

-- Acceso a la tabla desde la app (por si no marcaste "Grant API access" al crear el proyecto).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.docs to authenticated;
revoke all on public.docs from anon;

create index if not exists docs_user_path_idx on public.docs (user_id, path text_pattern_ops);
