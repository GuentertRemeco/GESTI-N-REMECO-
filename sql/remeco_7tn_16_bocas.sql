-- Autoconsumo 7 TN: tiene 16 bocas, no 12.
--
-- Corrige el texto que sale en el PDF del cliente, en "7tn" y en
-- "7tn con Alero al medio". Se puede correr mas de una vez: la segunda vez
-- ya no encuentra "12 bocas" y no cambia nada. No toca precios ni ventas.

update precios
   set descripciones = replace(descripciones::text, '12 bocas', '16 bocas')::jsonb
 where tipo = 'comedero'
   and modelo in ('7tn', '7tn con Alero al medio')
   and descripciones::text like '%12 bocas%';
