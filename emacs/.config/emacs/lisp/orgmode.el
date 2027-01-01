;;; orgmode.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-
;;; Commentary:
;; Simple org-mode config for managing an existing markdown system with an org folder.

;;; Code:
(use-package org
  :straight (:type built-in)
  :ensure t
  :init
  (setq org-directory
        (if (sailorfe/in-termux)
            "~/storage/shared/org/"
          (expand-file-name "~/d/org/")))
  :config
  (setq org-agenda-files (list org-directory))

  (setq org-default-notes-file
        (expand-file-name "inbox.org" org-directory))

  (setq org-refile-targets
        `((,(expand-file-name "tasks.org" org-directory) :maxlevel . 2)
          (,(expand-file-name "foss.org" org-directory) :maxlevel . 2)
          (,(expand-file-name "midheaven.org" org-directory) :maxlevel . 2)
          (,(expand-file-name "draft.org" org-directory) :maxlevel . 2)
          (,(expand-file-name "knitting.org" org-directory) :maxlevel . 2)
          (,(expand-file-name "reference.org" org-directory) :maxlevel . 1)
          (,(expand-file-name "health.org" org-directory) :maxlevel . 1)
          (,(expand-file-name "calendar.org" org-directory) :maxlevel . 1)))

  ;; Show file name in the completion list
  (setq org-refile-use-outline-path 'file)
  ;; Needed for completion frameworks (vertico, ivy, helm) to complete the path in one go
  (setq org-outline-path-complete-in-steps nil)
  ;; Allow creating new parent headings on the fly
  (setq org-refile-allow-creating-parent-nodes 'confirm)
  )

;; keybindings
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

(defun sailorfe/org-timestamp-now-active ()
  (interactive)
  (org-time-stamp '(16)))

(defun sailorfe/org-timestamp-now-inactive ()
  (interactive)
  (org-time-stamp '(16) t))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c C-/") #'sailorfe/org-timestamp-now-active)
  (define-key org-mode-map (kbd "C-c /") #'sailorfe/org-timestamp-now-inactive))

(setq org-log-done 'time)

(setq org-startup-indented t)

(setq org-hide-emphasis-markers t)

(setq org-agenda-start-on-weekday 1)

(setq org-log-into-drawer t)

(setq org-todo-keywords
      '((sequence
         "TODO(t)"
         "NEXT(n)"
         "PROG(p)"
         "WAIT(w)"
         "|"
         "DONE(d)"
         "VOID(v)")))

(defface sailorfe-org-todo-next
  '((t (:inherit org-todo)))
  "Face for NEXT tasks."
  :group 'org-faces)

(defface sailorfe-org-todo-prog
  '((t (:inherit org-todo)))
  "Face for PROG tasks."
  :group 'org-faces)

(defface sailorfe-org-todo-wait
  '((t (:inherit org-todo)))
  "Face for WAIT tasks."
  :group 'org-faces)

(defface sailorfe-org-todo-void
  '((t (:inherit org-todo)))
  "Face for VOID tasks."
  :group 'org-faces)

(setq org-todo-keyword-faces
      '(("NEXT" . sailorfe-org-todo-next)
        ("PROG" . sailorfe-org-todo-prog)
        ("WAIT" . sailorfe-org-todo-wait)
        ("VOID" . sailorfe-org-todo-void)))

(setq org-capture-templates
      `(
        ("n" "quick note"
         entry
         (file ,org-default-notes-file)
         "* %U %?\n%a\n")

        ("t" "one-time task"
         entry
         (file ,(expand-file-name "tasks.org" org-directory))
         "* TODO %?\n%U\n%a\n")

        ("h" "recurring task"
         entry
         (file ,org-default-notes-file)
         "* TODO %?\n%U\n\n:PROPERTIES:\n:STYLE: habit\n:END:")

        ("e" "event"
         entry
         (file ,(expand-file-name "calendar.org" org-directory))
         "* %^T %^{title}\n%?")

        ("d" "daily log"
         entry
         (file+datetree ,(expand-file-name "journal.org" org-directory))
         "* done / learned\n\n* watched / heard / read\n\n* misc\n")

        ("b" "bookmark"
         entry
         (file+headline ,(expand-file-name "reference.org" org-directory) "bookmarks")
         "* [[%^{url}][%^{title}]]\n:PROPERTIES:\n:CREATED: %U\n:END:\n\n%?")

        ("k" "knitting project"
         entry
         (file+headline ,(expand-file-name "knitting.org" org-directory) "projects")
         "* PROG %^{title}\n:PROPERTIES:\n:STARTED: %U\n:NEEDLES: %^{needles}\n:YARN: %^{yarn}\n:PATTERN: %^{pattern}\n:END:")

        ("m" "lunation"
         entry
         (file+headline ,(expand-file-name "health.org" org-directory) "🌖")
         "* %<%Y-%m-%d>\n:PROPERTIES:\n:START: %u\n:END:\n:")

        )
      )

;; don't scan for blocked tasks on every agenda build
(setq org-agenda-dim-blocked-tasks nil)

;; load babel backends on first source-block run, not at startup
(defun sailorfe/org-babel-setup (&rest _)
  (advice-remove 'org-babel-execute-src-block #'sailorfe/org-babel-setup)
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((C . t) (python . t) (shell . t) (emacs-lisp . t) (lua . t))))

(with-eval-after-load 'ob-core
  (advice-add 'org-babel-execute-src-block :before #'sailorfe/org-babel-setup))

(provide 'orgmode)
;;; orgmode.el ends here
