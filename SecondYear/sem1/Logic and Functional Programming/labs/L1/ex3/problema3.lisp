;ex 3 
;a) produsul a 2 vectori
(defun produs( l1 l2)
  (cond
     ((null l1) nil)
     (t (cons (* (car l1) (car l2)) (produs (cdr l1) (cdr l2))))
  )
)



;b) adancimea listei
(defun maximAdancime (l)
  (cond
    ((null l) 0)
    (t (max (adancime (car l))
	     (maximAdancime (cdr l))))
  )
)

(defun adancime(l)
  (cond
    ((atom l) 0)
    (t (+ 1 (maximAdancime l)))
  )
)


;c) sortare fara pastrarea dublurilor
(defun insereazaSortat (e l)
  (cond
   ((null l) (cons e nil))
   ((< e (car l)) (cons e l))
   ((= e (car l)) l)
   (t (cons (car l) (insereazaSortat e (cdr l))))
  )
)

(defun sortare (l)
 (cond
    ((null l) nil)
    (t (insereazaSortat (car l) (sortare (cdr l))))
 ) 
)

;d)intersectia a 2 a multimi
(defun apartine (e l)
  (cond
    ((null l) nil)
    ((equal e (car l)) t)
    (t (apartine e (cdr l)))
  )
)

(defun intersectie (l1 l2)
  (cond
    ((null l1) nil)
    ((apartine (car l1) l2)
        (cons (car l1) (intersectie (cdr l1) l2)))
    (t (intersectie (cdr l1) l2))
  )
)




;(sortare '(4 2 4 1 3 2))
;(intersectie '(1 2 3 4) '(2 4 6))
;(adancime '(A (B C)))