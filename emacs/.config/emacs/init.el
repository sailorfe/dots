;;; init.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-
;;; Commentary:
;; Launches everything in lisp/.

;;; Code:

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(defun sailorfe/in-termux ()
  (file-directory-p "/data/data/com.termux/files/home"))

(require 'bootstrap)
(require 'paths)
(require 'evil)
(require 'tools)
(require 'ui)
(require 'completion)
(require 'orgmode)
(require 'writing)

;; private config
(require 'caldav)
(require 'feed)

(unless (sailorfe/in-termux)
  (require 'email))

;; startup
(setq org-agenda-window-setup 'only-window)

(setq initial-buffer-choice
      (lambda ()
        (org-agenda-list)
        (get-buffer "*Org Agenda*")))

;;; init.el ends here

;; Custom variables and faces
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(safe-local-variable-values '((lexical-binding . t)))
 '(warning-suppress-log-types '((emacs))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
