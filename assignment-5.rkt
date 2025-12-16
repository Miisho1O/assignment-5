#lang racket
(provide (all-defined-out))  

;; 1) sequence: generate numbers from low to high with a stride
(define (sequence low high stride)
  (if (> low high)
      '()
      (if (> (+ low stride) high)
          (list low)
          (cons low (sequence (+ low stride) high stride)))))

;; 2) string-append-map: append a suffix to every string in a list
(define (string-append-map xs suffix)
  (map (λ (x) (string-append x suffix)) xs))

;; 3) sum-square-diff: difference between square of sum and sum of squares
(define (sum-square-diff n)
  (let* ([sum (for/fold ([s 0]) ([i (in-range 1 (+ n 1))]) (+ s i))]
         [square-of-sum (* sum sum)]
         [sum-of-squares (for/fold ([s 0]) ([i (in-range 1 (+ n 1))]) (+ s (* i i)))])
    (- square-of-sum sum-of-squares)))

;; 4) count-nucleotides: count A, C, G, T in a DNA string
(define (count-nucleotides dna)
  (if (empty? dna)
      '(0 0 0 0)
      (let* ([first-char (string-ref dna 0)]
             [first-count (cond
                            [(char=? first-char #\A) '(1 0 0 0)]
                            [(char=? first-char #\C) '(0 1 0 0)]
                            [(char=? first-char #\G) '(0 0 1 0)]
                            [(char=? first-char #\T) '(0 0 0 1)]
                            [else '(0 0 0 0)])])
        (map + first-count (count-nucleotides (substring dna 1))))))

;; 5) dna-to-rna: convert DNA string to RNA (replace T with U)
(define (dna-to-rna dna)
  (if (empty? dna)
      ""
      (let ([first-nuc (if (char=? (string-ref dna 0) #\T) "U" (string (string-ref dna 0)))])
        (string-append first-nuc (dna-to-rna (substring dna 1))))))

;; TESTS - temporary
(displayln (sequence 1 10 2))           ; Expected: '(1 3 5 7 9)
(displayln (string-append-map '("a" "b") "_X")) ; Expected: '("a_X" "b_X")
(displayln (sum-square-diff 5))         ; Expected: 170
(displayln (count-nucleotides "ACGTAC")) ; Expected: '(2 2 1 1)
(displayln (dna-to-rna "ACGTAC"))       ; Expected: "ACGUAC"
