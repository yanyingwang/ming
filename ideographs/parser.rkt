#lang racket/base


(define base
  (call-with-input-file "data/base.txt"
    (lambda (in)
      (let loop ([result '()])
        (define datum (read in))
        (if (eof-object? datum)
            (reverse result)
            (loop (cons datum result)))))))
