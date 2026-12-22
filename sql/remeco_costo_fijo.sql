-- Costo de producto fijado a mano en una venta.
--
-- Por defecto el costo de lo que fabrica Remeco sale de la tabla de costos.
-- Si en una venta se escribe otro costo a mano, esa venta guarda esta marca
-- y usa el costo escrito en vez del de la tabla.
-- Es solo agregar una columna: no cambia ni borra nada.

alter table public.ventas
  add column if not exists costo_fijo boolean not null default false;
