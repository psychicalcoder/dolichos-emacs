;;; -*- lexical-binding: t -*-

(require 'package)

(defun dolichos--ensure-quelpa ()
  "check if quelpa is installed, if not bootstrap it"
  (unless (package-installed-p 'quelpa)
    (with-temp-buffer
      (url-insert-file-contents "https://raw.githubusercontent.com/quelpa/quelpa/master/quelpa.el")
      (eval-buffer)
      (quelpa-self-upgrade))))

(defun dolichos--ensure-leaf ()
  "install leaf with quelpa"
  (unless (package-installed-p 'leaf)
    (quelpa 'leaf))

  (add-to-list 'load-path "/home/marvin/leaf-keywords.el/")  
  ;; (unless (package-installed-p 'leaf-keywords)
  ;;  (quelpa 'leaf-keywords))
  )

(dolichos--ensure-quelpa)
(dolichos--ensure-leaf)

(leaf leaf-keywords
  :require t
  :config
  (leaf-keywords-init))

(leaf backup
  :setq
  (backup-directory-alist . `("." . ,(concat user-emacs-directory "backups"))))


(leaf dolichos
  :init
  (add-to-list 'load-path (concat (expand-file-name user-emacs-directory) "modules/"))
  :require
  dolichos-ac
  dolichos-ui
  dolichos-tools
  dolichos-ide
  dolichos-ai
  ;; dolichos-eshell
  dolichos-org
  )

(message "dolichos inititialized successfully")
