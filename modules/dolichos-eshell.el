;;; -*- lexical-binding: t -*-

(leaf eat
  :quelpa (eat :fetcher git
	       :url "https://codeberg.org/akib/emacs-eat"
	       :files ("*.el" ("term" "term/*.el") "*.texi"
		       "*.ti" ("terminfo/e" "terminfo/e/*")
		       ("terminfo/65" "terminfo/65/*")
		       ("integration" "integration/*")
		       (:exclude ".dir-locals.el" "*-tests.el")))
  :hook (eshell-load-hook . eat-eshell-mode)
  )

(provide 'dolichos-eshell)
