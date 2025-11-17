#lang scheme
#|
v1, v2: vectores numéricos (#(. . . )) de igual longitud.
umbral: número real (comparación estricta “>”).

Calcula de manera perezosa el primer índice en que la suma parcial
de los productos v1[i]*v2[i] supera el umbral. Si no se supera el umbral,
retorna 0.
|#
(define (indice-corte v1 v2 umbral)
  (define (producto i)
    (delay (* (vector-ref v1 i) (vector-ref v2 i))))

  ;función auxiliar
  (let loop ((i 0) (s 0))
    (if (= i (vector-length v1))
        0
        (let* ((prod (force (producto i))) 
               (nueva-s (+ s prod)))
          (if (> nueva-s umbral)
              (+ i 1)
              (loop (+ i 1) nueva-s))))))
