;;; writing.el --- sailorfe's Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Packages for writing prose.

;;; Code:
(use-package olivetti
  :hook ((org-mode . olivetti-mode)
         (markdown-mode . olivetti-mode))
  :config
  (add-hook 'olivetti-mode-hook
            (lambda ()
              (setq-local olivetti-body-width 110)
              (visual-line-mode 1))))

(use-package markdown-mode
  :mode ("\\.md\\'" . gfm-mode)
  :config
  (setq markdown-fontify-code-blocks-natively t))

;; (use-package pdf-tools
;;   :ensure t
;;   :config
;;   (pdf-loader-install)
;;   (add-hook 'pdf-view-mode-hook #'pdf-view-roll-minor-mode))

;; (add-to-list 'auto-mode-alist '("\\.pdf\\'" . pdf-view-mode))

(setq TeX-view-program-selection
      '((output-pdf "Zathura")))

(setq TeX-view-program-list
      '(("Zathura" "zathura %o")))

(defun insert-iso-date-minutes ()
  "Insert the current local ISO 8601 timestamp, to the minute."
  (interactive)
  (insert (format-time-string "%Y-%m-%dT%H:%M%:z")))

(global-set-key (kbd "C-c d") #'insert-iso-date-minutes)

(defun insert-iso-date-minutes-utc ()
  "Insert the current UTC ISO 8601 timestamp, to the minute."
  (interactive)
  (insert (format-time-string "%Y-%m-%dT%H:%MZ" nil t)))

(global-set-key (kbd "C-c u") #'insert-iso-date-minutes-utc )

(provide 'writing)
;;; writing.el ends here
