-- Cargo de cada integrante del equipo (Dueño, Administrador, etc.).
--
-- El rol 'admin' da el permiso de ver todo; el cargo es solo el nombre que
-- se muestra en la lista del equipo, para distinguir al dueño del
-- administrador. Es solo agregar una columna: no cambia permisos.

alter table public.vendedores
  add column if not exists cargo text;

update vendedores set cargo = 'Dueño'
 where user_id = (select id from auth.users where email='metalurgicaremeco4@gmail.com');

update vendedores set cargo = 'Administrador'
 where user_id = (select id from auth.users where email='guentergerhard@gmail.com');
