(import (chezscheme) (moi test) (moi-icons catalog))

(test "Every catalog icon has an asset"
  (expect (= 32 (length names)))
  (expect (string=? (path 'heart) "packages/moi-icons/heart.svg"))
  (expect-raises condition? (path 'missing))
  (for-each (lambda (k) (expect (file-exists? (format "assets/~a.svg" k)))) names))
