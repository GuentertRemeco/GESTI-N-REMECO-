-- Quien fabrica lo que se vende.
--
-- Algunas ventas son de productos que no fabrica Metalurgica Remeco: se
-- compran en otro lado y se cargan igual para organizar fletes y entregas.
-- Esta columna guarda el nombre de esa empresa. Si queda vacia, se entiende
-- que lo fabrica Remeco.
--
-- Es solo agregar una columna: no cambia ni borra nada.

alter table public.ventas
  add column if not exists fabricante text;
