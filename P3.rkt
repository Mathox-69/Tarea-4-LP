#lang scheme
#|
tabla: lista de asociación (alist) de pares (codigo . nombre)

codigos: lista de símbolos que representan códigos

Devuelve una lista con los nombres asociados a los códigos dados,
usando la tabla como referencia. Si un código no se encuentra en la tabla, se omite.
|#
;traducir codigos
(define traducir-codigos
  (lambda (tabla codigos)
    (cond
      [(null? codigos) null]
      [else
       (let
            (
             ; Devuelve el par (codigo . nombre) si el código existe en la tabla, o #f 
            (codigo? (lambda (codigo) (assoc codigo tabla)))
            ; Recibe un código válido, obtiene el nombre asociado en la tabla
            (nombre? (lambda (codigo) (cdr (assoc codigo tabla))))
            )
         ;filtro es una lista que contiene los codigos que existen en la tabla, y se le
         ;mapea "nombre?" para obtener una lista formada por los nombres de las claves
       (let ((filtro (filter codigo? codigos))) (map nombre? filtro)) )])))