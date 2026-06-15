;;; -*- lexical-binding: t -*-

(defun dolichos--set-frame-cursor-color (frame)
  (select-frame frame)
  (set-cursor-color "#fc03ba"))

(leaf doom-themes
  :quelpa t
  :config
  (load-theme 'doom-one-light t)
  )

(leaf simple-modeline
  :quelpa t
  :hook
  (after-init-hook . simple-modeline-mode)
  :config
  (column-number-mode t)
  )

(leaf emacs
  :custom
  ((inhibit-startup-screen . t)
   (enable-recursive-minibuffers . t))
  :config
  (tool-bar-mode 0)
  (scroll-bar-mode 0)
  (menu-bar-mode 0)
  :hook
  (after-make-frame-functions . dolichos--set-frame-cursor-color)
  (prog-mode-hook . display-line-numbers-mode)
  )

(leaf font
  :config
  (set-face-attribute 'default nil :font "Source Code Pro-12")
  (set-fontset-font t 'han "Noto Sans CJK TC Regular")
  (set-fontset-font t 'kana "Noto Sans CJK JP Regular")
  (set-fontset-font t 'hangul "Noto Sans CJK KR Regular")
  (set-fontset-font t 'cjk-misc "Noto Sans CJK TC Regular")
  )

(leaf nerd-icons
  :quelpa t
  :custom
  (nerd-icons-font-family . "Symbols Nerd Font Mono")
  :require t
  :config
  (nerd-icons-set-font)
  )

(provide 'dolichos-ui)    
