;;; completion.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Completion/code intelligence skeleton pretty much lifted from Doom.

;;; Code:

;; lsp

(use-package eglot
  :straight (:type built-in)
  :hook (((c-mode c-ts-mode python-mode python-ts-mode
                  sh-mode bash-ts-mode lua-mode lua-ts-mode)
          . eglot-ensure))
  :init
  (setq eglot-autoshutdown t
        eglot-sync-connect nil                       ; never block on connect
        eglot-events-buffer-size 0                   ; no JSON logging (old name)
        eglot-events-buffer-config '(:size 0 :format short)) ; (new name)
  :config
  ;; never request these at all
  (dolist (cap '(:inlayHintProvider :documentHighlightProvider))
    (add-to-list 'eglot-ignored-server-capabilities cap)))

(use-package lua-mode
  :mode "\\.lua\\'")

(use-package csv-mode
  :defer t)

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
  :bind (
         ("C-x b" . consult-buffer)
         ("C-x C-r" . consult-recent-file)
         ))

(use-package corfu
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.25)
  (corfu-auto-prefix 3)
  (text-mode-ispell-word-completion nil)
  (corfu-cycle t))

(use-package yasnippet
  :hook (prog-mode . yas-minor-mode))

;; spelling

(use-package jinx
  ;; requires libenchant-dev (debian) enchant2-dev (alpine)
  :hook (text-mode . jinx-mode)
  :bind (("C-;" . jinx-correct)))

;; my beloathed

;; (with-eval-after-load 'flycheck
;;  (add-to-list 'flycheck-disabled-checkers 'emacs-lisp-checkdoc))

(provide 'completion)
;;; completion.el ends here
