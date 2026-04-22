#lang racket

(define self "#lang racket\n\n(define self \"@\")\n\n(define (escape-and-print chars)\n  (cond\n    [(null? chars) (void)]\n\n    [(char=? (car chars) #\\newline)\n     (display \"\\\\n\")\n     (escape-and-print (cdr chars))]\n\n    [(char=? (car chars) #\\\")\n     (display \"\\\\\\\"\")\n     (escape-and-print (cdr chars))]\n\n    [(char=? (car chars) #\\\\)\n     (display \"\\\\\\\\\")\n     (escape-and-print (cdr chars))]\n\n    [else\n      (display (car chars))\n      (escape-and-print (cdr chars))]\n    )\n  )\n\n(define (get-c-blob chars)\n  (cond\n    [(null? chars) '()]\n    [(= (char->integer (car chars)) 124) (cdr chars)]\n    [else (get-c-blob (cdr chars))]\n    )\n  )\n\n(define (print-c-code c-chars all-chars)\n  (cond\n    [(null? c-chars) (void)]\n\n    [(= (char->integer (car c-chars)) 64)\n     (escape-and-print all-chars)\n     (print-c-code (cdr c-chars) all-chars)]\n\n    [else\n      (display (car c-chars))\n      (print-c-code (cdr c-chars) all-chars)]\n    )\n  )\n\n(define all-chars (string->list self))\n(define c-chars (get-c-blob all-chars))\n\n(print-c-code c-chars all-chars)\n|#include <stdio.h>\n#include <string.h>\n\nint main() {\n    char buf[256];\n    for (;;) {\n        char *s = fgets(buf, sizeof(buf), stdin);\n        // clang-format off\n        const char *self = \"@\";\n        if (s == NULL) {\n            return 0;\n        }\n        while (*s) {\n            if (*s == 'q') {\n                int n = strlen(self);\n                for (int i = 0; self[i] != 124; i++) {\n                    if (self[i] == 64) {\n                        for (int j = 0; j < n; j++) {\n                            switch (self[j]) {\n                                case '\\n':\n                                    printf(\"\\\\n\");\n                                    break;\n                                case '\"':\n                                    printf(\"\\\\\\\"\");\n                                    break;\n                                case '\\\\':\n                                    printf(\"\\\\\\\\\");\n                                    break;\n                                default:\n                                    printf(\"%c\", self[j]);\n                            }\n                        }\n                    } else {\n                        printf(\"%c\", self[i]);\n                    }\n                }\n                s++;\n            }\n\n            return 0;\n        }\n    }\n}")

(define (escape-and-print chars)
  (cond
    [(null? chars) (void)]

    [(char=? (car chars) #\newline)
     (display "\\n")
     (escape-and-print (cdr chars))]

    [(char=? (car chars) #\")
     (display "\\\"")
     (escape-and-print (cdr chars))]

    [(char=? (car chars) #\\)
     (display "\\\\")
     (escape-and-print (cdr chars))]

    [else
      (display (car chars))
      (escape-and-print (cdr chars))]
    )
  )

(define (get-c-blob chars)
  (cond
    [(null? chars) '()]
    [(= (char->integer (car chars)) 124) (cdr chars)]
    [else (get-c-blob (cdr chars))]
    )
  )

(define (print-c-code c-chars all-chars)
  (cond
    [(null? c-chars) (void)]

    [(= (char->integer (car c-chars)) 64)
     (escape-and-print all-chars)
     (print-c-code (cdr c-chars) all-chars)]

    [else
      (display (car c-chars))
      (print-c-code (cdr c-chars) all-chars)]
    )
  )

(define all-chars (string->list self))
(define c-chars (get-c-blob all-chars))

(print-c-code c-chars all-chars)
