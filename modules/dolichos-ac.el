;;; -*- lexical-binding: t -*-

(leaf vertico
  :quelpa t
  :custom
  (vertico-cycle . t)
  :init
  (vertico-mode))

(leaf vertico-directory
  :bind
  (:vertico-map
   :package vertico
   ("RET" . vertico-directory-enter)
   ("<left>" . vertico-directory-up)
   ("<right>" . vertico-directory-enter)
   ))

(leaf company
  :quelpa t
  :custom
  ((company-idle-delay . 0.3)
   (company-minimum-prefix-length . 2)
   (company-show-numbers . t)
   (company-selection-wrap-around . t))
  :config
  (setq company-backends '(company-capf company-files company-keywords company-etags))
  :hook
  (after-init-hook . global-company-mode))

(leaf consult
  :quelpa t
  :bind
  ("C-b" . consult-buffer)
  ("M-y" . consult-yank-pop)
  ("M-s" . consult-line)
  ("M-g g" . consult-goto-line))

(leaf orderless
  :quelpa t
  :custom
  ((completion-styles . '(orderless basic))
   (completion-category-defaults . nil)
   (completion-category-overrides . '((file (styles partial-completion))))))

(provide 'dolichos-ac)
