;;; paths.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; XDG compliance and file wrangling.

;;; Code:

;; ===========================================================================
;; shell
;; ===========================================================================

(use-package exec-path-from-shell
  ;; only for gui emacs!
  :if (and (not (sailorfe/in-termux))
           (or (daemonp) (display-graphic-p)))
  :init
  (setq exec-path-from-shell-arguments '("-l")) ; no slow interactive shell
  :config
  (exec-path-from-shell-initialize))

;; ===========================================================================
;; xdg directories
;; ===========================================================================

(defconst emacs-config-dir
  (expand-file-name "emacs/"
                    (or (getenv "XDG_CONFIG_HOME")
                        "~/.config/")))

(defconst emacs-state-dir
  (expand-file-name "emacs/"
                    (or (getenv "XDG_STATE_HOME")
                        "~/.local/state/")))

(defconst emacs-cache-dir
  (expand-file-name "emacs/"
                    (or (getenv "XDG_CACHE_HOME")
                        "~/.local/cache/")))

(defconst emacs-data-dir
  (expand-file-name "emacs/"
                    (or (getenv "XDG_DATA_HOME")
                        "~/.local/share/")))

(make-directory emacs-state-dir t)
(make-directory emacs-cache-dir t)
(make-directory emacs-data-dir t)

;; ===========================================================================
;; persistence
;; ===========================================================================

;; -- auto-save --------------------------------------------------------------

(let ((dir (expand-file-name "auto-save/" emacs-state-dir)))
  (make-directory dir t)
  (setq auto-save-file-name-transforms
        `((".*" ,dir t))))

(setq auto-save-list-file-prefix
      (expand-file-name "auto-save/sessions-" emacs-state-dir))

;; -- backups ---------------------------------------------------------------

(let ((dir (expand-file-name "backups/" emacs-state-dir)))
  (make-directory dir t)
  (setq backup-directory-alist `(("." . ,dir))))

;; -- desktop ---------------------------------------------------------------

(setq desktop-path
      (list (expand-file-name "desktop/" emacs-state-dir)))

(make-directory (expand-file-name "desktop/" emacs-state-dir) t)

;; restore 5 buffers, the rest when idle
(setq desktop-restore-eager 5
      desktop-lazy-verbose nil)
(desktop-save-mode 1)

;; -- state ------------------------------------------------------------------
(setq bookmark-default-file
      (expand-file-name "bookmarks.el" emacs-state-dir)
      project-list-file
      (expand-file-name "projects.el" emacs-state-dir)
      recentf-save-file
      (expand-file-name "recentf.el" emacs-state-dir))

(recentf-mode 1)

;; ===========================================================================
;; file behavior
;; ===========================================================================

;; -- lock files -------------------------------------------------------------
(setq create-lockfiles nil)

;; -- auto-revert -----------------------------------------------------------
(global-auto-revert-mode 1)

(setq auto-revert-verbose nil
      auto-revert-check-vc-info nil
      auto-revert-avoid-polling t
      auto-revert-interval 30)

(provide 'paths)
;;; paths.el ends here
