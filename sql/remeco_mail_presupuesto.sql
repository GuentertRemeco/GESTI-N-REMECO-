-- Mail que sale en los presupuestos de cada vendedor.
--
-- Si queda vacio, sale el mail de la fabrica (para la empresa de la fabrica)
-- o el mail con el que la persona entra al programa (para otras empresas).
-- Es solo agregar una columna: no cambia ni borra nada.

alter table public.vendedores
  add column if not exists email_presupuesto text;
