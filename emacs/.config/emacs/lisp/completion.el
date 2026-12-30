;;; completion.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Completion/code intelligence skeleton pretty much lifted from Doom.

;;; Code:

;; lsp

(use-package eglot
  :ensure nil
  :hook
  ((c-mode . eglot-ensure)
   (c-ts-mode . eglot-ensure)
   (python-mode . eglot-ensure)
   (sh-mode . eglot-ensure)
   (lisp-mode . eglot-ensure))
  :config
  (add-to-list 'eglot-server-programs
               '((sh-mode bash-ts-mode)
                 . ("bash-language-server" "start")))
  ;; trying this due to eglot file watch limit
  ;; https://www.jamescherti.com/emacs-eglot-performance/
  (setq eglot-autoshutdown t)
  )

(add-hook 'eglot-managed-mode-hook (lambda () (eglot-inlay-hints-mode -1)))

(use-package lua-mode
  :ensure t
  :mode "\\.lua\\'"
  :hook ((lua-mode . eglot-ensure)
         (lua-ts-mode . eglot-ensure))
  :config
  (with-eval-after-load 'eglot
    (add-to-list 'eglot-server-programs
                 '(lua-mode . ("lua-language-server")))
    (add-to-list 'eglot-server-programs
                 '(lua-ts-mode . ("lua-language-server")))))

(use-package csv-mode)

;; formatting

(use-package apheleia
  :config
  (apheleia-global-mode +1))

;; completion

(use-package vertico
  :init
  (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic)))

(use-package marginalia
  :init
  (marginalia-mode))

(use-package consult
  :config
  :bind (
         ("C-x b" . consult-buffer)
         ("C-x C-r" . consult-recent-file)
         ))

(use-package corfu
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t)
  (corfu-cycle t))

(use-package yasnippet
  :hook (prog-mode . yas-minor-mode))

;; spellling

(use-package jinx
  ;; requires libenchant-dev (debian) enchant2-dev (alpine)
  :hook (text-mode . jinx-mode)
  :bind (("C-;" . jinx-correct)))

;; my beloathed

;; (with-eval-after-load 'flycheck
;;  (add-to-list 'flycheck-disabled-checkers 'emacs-lisp-checkdoc))

(provide 'completion)
;;; completion.el ends here
