-- Loja da Prix — banco de dados no Supabase
-- Como usar: Supabase > SQL Editor > New query > cole tudo isto > Run.
-- Depois: Authentication > Users > Add user (e-mail da administradora + a
-- senha do menu secreto). Por fim, copie Project URL e a chave anon/public
-- em Project Settings > API e envie para quem publica a página.
-- NUNCA envie nem cole na página a chave service_role.

create extension if not exists pgcrypto;

create table if not exists public.loja_estado (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.pedidos (
  id uuid primary key default gen_random_uuid(),
  codigo text unique not null,
  status text not null default 'novo'
    check (status in ('novo','pago','enviado','cancelado')),
  dados jsonb not null,
  created_at timestamptz not null default now()
);

alter table public.loja_estado enable row level security;
alter table public.pedidos enable row level security;

-- Visitantes leem catálogo/preços/estoque/configurações.
drop policy if exists "loja_estado leitura publica" on public.loja_estado;
create policy "loja_estado leitura publica"
  on public.loja_estado for select
  to anon, authenticated
  using (true);

-- Só a administradora conectada (Supabase Auth) altera o estado da loja.
drop policy if exists "loja_estado escrita admin" on public.loja_estado;
create policy "loja_estado escrita admin"
  on public.loja_estado for all
  to authenticated
  using (true)
  with check (true);

-- Só a administradora conectada vê e atualiza pedidos.
drop policy if exists "pedidos leitura admin" on public.pedidos;
create policy "pedidos leitura admin"
  on public.pedidos for select
  to authenticated
  using (true);

drop policy if exists "pedidos atualizacao admin" on public.pedidos;
create policy "pedidos atualizacao admin"
  on public.pedidos for update
  to authenticated
  using (true)
  with check (true);

-- Registro de pedido pelo visitante: valida e baixa o estoque e grava o
-- pedido numa operação só, sem dar ao visitante acesso direto às tabelas.
create or replace function public.registrar_pedido(p_pedido jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_data jsonb;
  v_catalog jsonb;
  v_item jsonb;
  v_idx int;
  v_stock int;
  v_qty int;
begin
  select data into v_data
    from public.loja_estado
   where id = 'principal'
   for update;

  if found then
    v_catalog := coalesce(v_data -> 'catalog', '[]'::jsonb);
    for v_item in select * from jsonb_array_elements(coalesce(p_pedido -> 'items', '[]'::jsonb))
    loop
      select (ordinality - 1)::int into v_idx
        from jsonb_array_elements(v_catalog) with ordinality as t(elem, ordinality)
       where elem ->> 'id' = v_item ->> 'id'
       limit 1;
      if v_idx is null then
        raise exception 'Disco nao encontrado no catalogo: %', coalesce(v_item ->> 'title', v_item ->> 'id');
      end if;
      v_stock := coalesce((v_catalog -> v_idx ->> 'stock')::int, 1);
      v_qty := coalesce((v_item ->> 'qty')::int, 0);
      if v_qty <= 0 or v_stock < v_qty then
        raise exception 'Estoque insuficiente para %', coalesce(v_item ->> 'title', 'o disco');
      end if;
      v_catalog := jsonb_set(v_catalog, array[v_idx::text, 'stock'], to_jsonb(v_stock - v_qty));
    end loop;
    update public.loja_estado
       set data = jsonb_set(v_data, '{catalog}', v_catalog),
           updated_at = now()
     where id = 'principal';
  end if;

  insert into public.pedidos (codigo, status, dados)
  values (p_pedido ->> 'code', 'novo', p_pedido);

  return jsonb_build_object('ok', true, 'codigo', p_pedido ->> 'code');
end;
$$;

revoke all on function public.registrar_pedido(jsonb) from public;
grant execute on function public.registrar_pedido(jsonb) to anon, authenticated;
