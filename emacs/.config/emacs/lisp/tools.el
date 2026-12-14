;;; tools.el --- sailorfe's Emacs configuration -*- lexical-binding: t;  -*-

;;; Commentary:
;; external packages with a bit more config and QoL extensions, commands

;;; Code:

;;; --- external packages ----------------------------------------------

;; vterm
(use-package vterm
  :commands vterm
  :config
  (setq vterm-shell "/bin/zsh"))

;; popper
(use-package popper
  :bind (("C-`"   . popper-toggle)
         ("M-`"   . popper-cycle)
         ("C-M-`" . popper-toggle-type))
  :init
  (setq popper-reference-buffers
        '("\\*Messages\\*"
          "Output\\*$"
          "\\*Async Shell Command\\*"
          "\\*vterm\\*"
          help-mode
          compilation-mode))
  (popper-mode +1)
  (popper-echo-mode +1)) ; for echo area hints

;; --- custom commands --------------------------------------------------

(defun sailorfe/open-emacs-config ()
  "Open `user-emacs-directory` in Dired."
  (interactive)
  (dired user-emacs-directory))

(global-set-key (kbd "C-x c") #'sailorfe/open-emacs-config)

;; vterm project viewer
(use-package project
  :bind
  (:map project-prefix-map
        ("t" . sailorfe/project-vterm))
  :config
  (defun sailorfe/project-vterm ()
    (interactive)
    (let ((default-directory (project-root (project-current t))))
      (vterm))))

(with-eval-after-load 'project
  (add-to-list 'project-switch-commands
               '(sailorfe/project-vterm "vterm" ?t)
               t))


;; --- ghosttext -------------------------------------------------------
(use-package atomic-chrome)
(atomic-chrome-start-server)

;; uuidgen
(use-package uuidgen)

(provide 'tools)
;;; tools.el ends here
