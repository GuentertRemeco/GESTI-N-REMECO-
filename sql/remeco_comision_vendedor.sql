-- Porcentaje de comision de cada vendedor.
--
-- Cada vendedor puede ganar un porcentaje distinto (por ejemplo uno recien
-- empezado, menos). Lo pone el administrador desde Configuracion, en el lapiz
-- de cada integrante del equipo. Si queda vacio se usa el porcentaje general
-- que ya existe en la configuracion.
--
-- Es solo agregar una columna: no cambia ni borra nada.

alter table public.vendedores
  add column if not exists comision_pct numeric;
