-- Autoconsumo 18 TN: se ofrece solo con alero grande.
--
-- 1) Agrega el modelo "18tn con alero grande" copiando todo del
--    "18tn con Alero al medio" (precio, medidas, foto).
-- 2) Desactiva "18tn con Alero al medio": no aparece al cotizar, pero no se
--    borra, asi las ventas ya cargadas siguen andando.
-- Se puede correr mas de una vez sin duplicar nada. No toca otros precios.

insert into precios (tipo, modelo, usd, orden, descripciones, imagen, activo)
select tipo, '18tn con alero grande', usd, orden, descripciones, imagen, true
  from precios
 where tipo = 'comedero' and modelo = '18tn con Alero al medio'
on conflict (tipo, modelo) do nothing;

update precios
   set activo = false
 where tipo = 'comedero' and modelo = '18tn con Alero al medio';
