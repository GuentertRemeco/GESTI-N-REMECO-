-- Costo de fabricar cada modelo (solo lo ven los administradores).
--
-- Con estos costos el sistema calcula la ganancia de cada venta y la
-- rentabilidad del mes. Los vendedores NO pueden leer esta tabla.
-- Si un modelo no tiene costo cargado, sus ventas no entran en la ganancia
-- (se avisa cuantas faltan) en vez de mostrar una ganancia falsa.
--
-- La fila especial tipo='extra', modelo='base_fibra' es lo que cuesta de
-- mas la base de fibra.

create table if not exists public.costos_modelo (
  empresa_id   bigint      not null,
  tipo         text        not null,
  modelo       text        not null,
  costo        numeric     not null default 0,
  actualizado  timestamptz not null default now(),
  primary key (empresa_id, tipo, modelo)
);

alter table public.costos_modelo enable row level security;

drop policy if exists costos_modelo_admin on public.costos_modelo;
create policy costos_modelo_admin on public.costos_modelo
  for all
  using      (empresa_id = mi_empresa() and mi_rol() = 'admin')
  with check (empresa_id = mi_empresa() and mi_rol() = 'admin');
