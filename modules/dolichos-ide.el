;; -*- lexical-binding: t -*-

(leaf flycheck
  :quelpa t)

(leaf lsp-mode
  :require yasnippet flycheck
  :quelpa
  (spinner :fetcher github :repo "Malabarba/spinner.el" :files ("*.el"))
  lsp-mode
  flycheck
  :init
  (yas-global-mode)
  :setq
  (lsp-keymap-prefix . "C-c l")
  :hook
  (c-mode-common-hook . lsp)
  )


(defcustom dolichos-default-python-venv-path nil
  "after setting the path, use `dolichos--setup-python-env' to setup the venv"
  )

(defun dolichos--setup-python-venv ()
  "setup python venv environment variables according to `dolichos-default-python-venv-path'"
  (let ((path (getenv "PATH"))
	(bin (concat (expand-file-name dolichos-default-python-venv-path)
		     "/bin")))
    (setenv "PATH" (concat bin "/:" path))
    (push bin exec-path))

  (setenv "VIRTUAL_ENV" (expand-file-name dolichos-default-python-venv-path)))

(leaf python-venv
  :custom
  (dolichos-default-python-venv-path . "~/python_home")
  :init
  (unless (eq nil dolichos-default-python-venv-path)
    (dolichos--setup-python-venv)))

(leaf lsp-pyright
  :quelpa t
  :custom (lsp-pyright-langserver-command . "basedpyright")
  :hook (python-mode-hook . (lambda ()
			      (require 'lsp-pyright)
			      (lsp))))

(leaf coq
  :quelpa proof-general company-coq
  :hook (coq-mode-hook . #'company-coq-mode)
  :config
  (set-fontset-font t 'unicode (font-spec :name "Latin Modern Math") nil 'prepend)
  )

(leaf sly :quelpa t)

(leaf scala-mode
  :quelpa t
  :mode "\\.scala\\'"
  )

(leaf sbt-mode
  :quelpa t
  :commands sbt-start sbt-command
  :config
  (substitute-key-definition
   'minibuffer-complete-word
   'self-insert-command
   minibuffer-local-completion-map)
  :setq
  (sbt:program-options . '("-Dsbt.supershell=false"))
  )

(leaf lsp-metals
  :quelpa t
  :hook
  (scala-mode-hook . lsp)
  )

(leaf go-ts-mode
  :require treesit
  :config
  (add-to-list 'treesit-language-source-alist '(go "https://github.com/tree-sitter/tree-sitter-go"))
  :mode "\\.go\\'"
  :hook
  (go-ts-mode-hook . lsp)
  (go-ts-mode-hook . (lambda () (setq tab-width 4)))
  :custom
  (go-ts-mode-indent-offset . 4)
  )

(leaf go-mod-ts-mode
  :require treesit
  :config
  (add-to-list 'treesit-language-source-alist '(gomod "https://github.com/camdencheek/tree-sitter-go-mod"))
  :mode "/go\\.mod\\'")

(leaf lsp-java
  :quelpa t
  :require t
  :hook (java-mode-hook . lsp))
  

(provide 'dolichos-ide)
