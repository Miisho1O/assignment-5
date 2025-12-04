#lang racket

(require rackunit)
(require "assignment-5.rkt")

(check-equal? (sequence 3 11 2) '(3 5 7 9 11) "sequence test 1")
(check-equal? (sequence 3 8 3) '(3 6) "sequence test 2")
(check-equal? (sequence 3 2 1) '() "sequence test 3")

(check-equal?
 (string-append-map
  '("a" "b" "c") "123")
 '("a123" "b123" "c123")
 "string-append-map test 1")
(check-equal?
 (string-append-map '() "123") '() "string-append-map test 2")

(check-equal? (sum-square-diff 10) 2640 "sum-square-diff 1")

(check-equal?
 (count-nucleotides "")
 ;(values 0 0 0 0) "count-nucleotides test 1")
 '(0 0 0 0) "count-nucleotides test 1")
(check-equal?
 (count-nucleotides "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC")
 ;(values 20 12 17 21) "count-nucleotides test 2")
 '(20 12 17 21) "count-nucleotides test 2")

(check-equal?
 (dna-to-rna "")
 "" "dna-to-rna test 1")
(check-equal?
 (dna-to-rna "GATGGAACTTGACTACGTAAATT")
 "GAUGGAACUUGACUACGUAAAUU" "dna-to-rna test 2")
