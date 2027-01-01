;;; early-init.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Runs before packages and the first frame.

;;; Code:

;; disable package.el
(setq package-enable-at-startup nil)

;; XDG compliance
(setq user-emacs-directory (expand-file-name "~/.config/emacs/"))

;; defer GC during startup
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 64 1024 1024)
                  gc-cons-percentage 0.1)))

;; file-name-handler-alist is consulted on every require/load.
;; blank it during init, then restore it before desktop reopens files
;; (depth -100 runs first), keeping anything added in the meantime.
(defvar sailorfe/file-name-handler-alist-backup file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'after-init-hook
          (lambda ()
            (setq file-name-handler-alist
                  (delete-dups (append file-name-handler-alist
                                       sailorfe/file-name-handler-alist-backup))))
          -100)

;; bigger reads from subprocesses (LSP servers)
(setq read-process-output-max (* 4 1024 1024))

;; don't draw bars just to remove them
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

(setq frame-inhibit-implied-resize t
      inhibit-compacting-font-caches t
      native-comp-async-report-warnings-errors 'silent)

;;; early-init.el ends here
