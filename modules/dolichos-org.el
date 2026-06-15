;;; -*- lexical-binding: t ;;;

(require 'org)

(defun dolichos--set-window-margin (&optional width)
  (unless width (setq width fill-column))
  (if (null (cdr (window-margins)))
      (set-window-margins nil 0 (- (window-body-width) width))
    (set-window-margins nil 0 0)))

(leaf org
  :require t
  :hook
  ((org-mode-hook . visual-line-mode)
   (org-mode-hook . dolichos--set-window-margin)
   ))

(leaf org-superstar
  :quelpa t
  :hook 
  ((org-mode-hook . org-superstar-mode)))

(setq org-directory "~/Documents/org"
      org-agenda-files (list "inbox.org" "agenda.org"))

(setq org-capture-templates
      `(("i" "Inbox" entry (file "inbox.org")
	,(concat "* TODO %?\n"
		 "/Entered on/ %U"))
	("m" "Meeting" entry (file+headline "agenda.org" "Future")
	 ,(concat "* %? :meeting:\n"
		  "<%<%Y-%m-%d %a %H:00>>"))
	))

(defun org-capture-inbox ()
  (interactive)
  (call-interactively 'org-store-link)
  (org-capture nil "i"))

(define-key global-map (kbd "C-c c") #'org-capture)
(define-key global-map (kbd "C-c i") #'org-capture-inbox)
(define-key global-map (kbd "C-c a") #'org-agenda)

(setq org-agenda-hide-tags-regexp ".")

(setq org-agenda-prefix-format
      '((agenda . " %i %-12:c%?-12t% s")
        (todo   . " ")
        (tags   . " %i %-12:c")
        (search . " %i %-12:c")))


(setq org-refile-targets '(("projects.org" :regexp "\\(?:\\(?:Note\\|Task\\)s\\)"))
      org-refile-use-outline-path 'file
      org-outline-path-complete-in-steps nil)

(setq org-todo-keywords
      '((sequence "TODO(t)" "NEXT(n)" "HOLD(h)" "|" "DONE(d)")))

(defun log-todo-next-creation-date (&rest ignore)
  "Log NEXT creation time in the property drawer under the key 'ACTIVATED'"
  (when (and (string= (org-get-todo-state) "NEXT")
	     (not (org-entry-get nil "ACTIVATED")))
    (org-entry-put nil
		   "ACTIVATED"
		   (format-time-string "[%Y-%m-%d]"))))
(add-hook 'org-after-todo-state-change-hook #'log-todo-next-creation-date)

(provide 'dolichos-org)
