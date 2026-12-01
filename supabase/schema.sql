-- VistoriaImóvel Locação — Aluno 31
-- Execute no SQL Editor do Supabase.

create table if not exists public.itens_vistoria_imovel (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  comodo text not null,
  estado_conservacao text not null
    check (estado_conservacao in ('Ótimo', 'Bom', 'Regular', 'Ruim')),
  observacao text,
  foto_base64 text,
  created_at timestamptz not null default now()
);

create index if not exists itens_vistoria_imovel_user_id_idx
  on public.itens_vistoria_imovel (user_id);

alter table public.itens_vistoria_imovel enable row level security;

drop policy if exists "Usuários podem visualizar seus registros" on public.itens_vistoria_imovel;
create policy "Usuários podem visualizar seus registros"
  on public.itens_vistoria_imovel
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Usuários podem criar seus registros" on public.itens_vistoria_imovel;
create policy "Usuários podem criar seus registros"
  on public.itens_vistoria_imovel
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Usuários podem atualizar seus registros" on public.itens_vistoria_imovel;
create policy "Usuários podem atualizar seus registros"
  on public.itens_vistoria_imovel
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Usuários podem excluir seus registros" on public.itens_vistoria_imovel;
create policy "Usuários podem excluir seus registros"
  on public.itens_vistoria_imovel
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);

-- Nota: created_at é usado pela ordenação do relatório no frontend.
