#lang racket
(provide (all-defined-out))  

;; 1) sequence
(define (sequence low high stride)
  (if (> low high)
      '()
      (if (> (+ low stride) high)
          (list low)
          (cons low (sequence (+ low stride) high stride)))))

;; 2) string-append-map
(define (string-append-map xs suffix)
  (map (λ (x) (string-append x suffix)) xs))

;; 3) sum-square-diff
(define (sum-square-diff n)
  (let* ([sum (for/fold ([s 0]) ([i (in-range 1 (+ n 1))]) (+ s i))]
         [square-of-sum (* sum sum)]
         [sum-of-squares (for/fold ([s 0]) ([i (in-range 1 (+ n 1))]) (+ s (* i i)))])
    (- square-of-sum sum-of-squares)))

;; 4) count-nucleotides
(define (count-nucleotides dna)
  (if (= (string-length dna) 0)
      '(0 0 0 0)
      (let ([counts (cond
                      [(char=? (string-ref dna 0) #\A) '(1 0 0 0)]
                      [(char=? (string-ref dna 0) #\C) '(0 1 0 0)]
                      [(char=? (string-ref dna 0) #\G) '(0 0 1 0)]
                      [(char=? (string-ref dna 0) #\T) '(0 0 0 1)]
                      [else '(0 0 0 0)])])
        (map + counts
             (count-nucleotides (substring dna 1))))))

;; 5) dna-to-rna
(define (dna-to-rna dna)
  (if (= (string-length dna) 0)
      ""
      (let ([nuc (if (char=? (string-ref dna 0) #\T)
                     "U"
                     (string (string-ref dna 0)))])
        (string-append nuc
                       (dna-to-rna (substring dna 1))))))

(displayln (sequence 1 9 2))
(displayln (string-append-map '("a" "b") "_X"))
(displayln (sum-square-diff 10))
(displayln (count-nucleotides "ACGTAC"))
(displayln (dna-to-rna "ACGTAC"))