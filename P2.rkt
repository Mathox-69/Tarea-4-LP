#lang scheme
#|
recurso: símbolo que identifica el recurso ( titanio, cobre, litio).

escaneo: símbolo o lista de símbolos y/o sublistas que modela la jerarquía de lecturas del radar.

a: acumulador, iniciado en 0

La funcion auxiliar entrega como resultado la cantidad de veces que esta presente el recurso en el escaneo.
Si escaneo es null, devuelve a
Si el escaneo es un simbolo, verifica que sea igual a el recurso, en caso de, se le suma 1 a "a", en caso contrario, no se hace nada.
Si escaneo es un "pair", se llama recursivamente a aux, pasandole: recurso, el resto del escaneo y a "a", se le pasa aux, usando la sub-lista
Por ultimo, se si el recurso es igual al primer elemento de la lista, se le suma 1 a "a"
|#
;auxiliar
(define aux
  (lambda (recurso escaneo a)
    (cond
      [(null? escaneo) a]
      [(symbol? escaneo)
       (if (eq? recurso escaneo)
           (+ a 1)
           a)]
      [(pair? (car escaneo)) (aux recurso (cdr escaneo) (aux recurso (car escaneo) a))]
      [else (if(eq? (car escaneo) recurso)
               (aux recurso (cdr escaneo) (+ a 1))
               (aux recurso (cdr escaneo) a))])))
#|
recurso: símbolo que identifica el recurso ( titanio, cobre, litio).

escaneo: símbolo o lista de símbolos y/o sublistas que modela la jerarquía de lecturas del radar.

Una funcion por recursion por cola, que llama a la funcion auxiliar, entregandole: recurso, escaneo e inicializando "a" en 0
|#
;radar detecta
(define radar-detecta
  (lambda (recurso escaneo)
    (aux recurso escaneo 0)))