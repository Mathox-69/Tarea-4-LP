#lang scheme

#|
f: funcion de una variable numerica

lecturas: lista de numeros que representan intensidades/retornos del sonar.

Una funcion de recursion simple, que construye una nueva lista, con el primer elemento de la
lista siendo el primero de lecturas, aplicandole f, y el resto se forma llamando a calibra-simple con
el resto de las lecturas, aplicandole f. En caso de que lecturas sea nula, devuelve null.
|#
;calibra simple
(define calibra-simple
  (lambda (f lecturas)
    (cond
      [(null? lecturas) null]
      [else (cons (f (car lecturas)) (calibra-simple f (cdr lecturas)))])))
    
;calibra cola
#|
f: funcion de una variable numerica

lecturas: lista de numeros que representan intensidades/retornos del sonar.

a: acumulador que se inicializa como una lista vacia '()

Una funcion auxiliar, que crea una nueva lista. Se llama a si misma, en donde en cada paso iterativo, agrega el primer
elemento del resto de las lecturas, al acumulador. Al estar las lecturas vacias, devuelve el acumulador al reves
|#
(define aux
  (lambda (f lec-res a)
    (cond
      [(null? lec-res) (reverse a)]
      [else(aux f (cdr lec-res) (cons (f (car lec-res)) a))])))

#|
f: funcion de una variable numerica

lecturas: lista de numeros que representan intensidades/retornos del sonar.

Una funcion de recursion de cola, que llama a la auxiliar, pasandole: f, lecturas y '()
|#
;calibra cola
(define calibra-cola
  (lambda (f lecturas)
    (aux f lecturas '())))

;corr-sat
(define corr-sat
  (lambda (x)
    (let ((y (+ x 5)))
      (max 0 (min 100 y)))))