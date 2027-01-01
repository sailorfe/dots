;;; tools.el --- sailorfe's Emacs configuration -*- lexical-binding: t;  -*-

;;; Commentary:
;; external packages with a bit more config and QoL extensions, commands

;;; Code:

;;; --- eww ------------------------------------------------------------

(use-package eww
  :straight (:type built-in)
  :defer t
  :init
  (setq eww-search-prefix
        "https://html.duckduckgo.com/html/?q=")

  (setq shr-width 100
        shr-max-image-proportion 0.6
        shr-use-fonts t
        shr-use-colors nil
        shr-indentation 2
        shr-bullet "• "
        shr-image-animate nil

        eww-auto-rename-buffer 'title
        eww-header-line-format "%t — %u"
        eww-history-limit 500
        eww-browse-url-new-window-is-tab nil

        url-privacy-level 'high)

  :config
  (setq-default shr-discard-aria-hidden t)

  (define-key eww-mode-map (kbd "j") #'next-line)
  (define-key eww-mode-map (kbd "k") #'previous-line)
  (define-key eww-mode-map (kbd "h") #'eww-back-url)
  (define-key eww-mode-map (kbd "l") #'eww-forward-url)

  (define-key eww-mode-map (kbd "J") #'shr-next-link)
  (define-key eww-mode-map (kbd "K") #'shr-previous-link)

  (define-key eww-mode-map (kbd "o") #'eww)
  (define-key eww-mode-map (kbd "O") #'eww-open-in-new-buffer)
  (define-key eww-mode-map (kbd "R") #'eww-readable)

  (define-key eww-mode-map (kbd "f") #'eww-toggle-fonts)
  (define-key eww-mode-map (kbd "i") #'eww-toggle-images)
  (define-key eww-mode-map (kbd "c") #'eww-copy-page-url)
  (define-key eww-mode-map (kbd "q") #'quit-window))


(setq browse-url-browser-function #'eww-browse-url)

(setq browse-url-secondary-browser-function
      #'browse-url-default-browser)

(global-set-key (kbd "C-c w") #'eww)
(global-set-key (kbd "C-c W") #'eww-browse-url)

(defun sailorfe/eww-open-at-point ()
  (interactive)
  (let ((url (or (thing-at-point 'url t)
                 (when (use-region-p)
                   (buffer-substring-no-properties
                    (region-beginning)
                    (region-end)))))
        (search (thing-at-point 'symbol t)))
    (eww (or url search))))

(global-set-key (kbd "C-c C-w") #'sailorfe/eww-open-at-point)

(with-eval-after-load 'eww
  (defun sailorfe/eww-typography ()
    (setq-local line-spacing 0.15)
    (setq-local cursor-type 'bar))

  (add-hook 'eww-mode-hook #'sailorfe/eww-typography))

(with-eval-after-load 'eww
  (define-key eww-mode-map (kbd "+") #'text-scale-increase)
  (define-key eww-mode-map (kbd "-") #'text-scale-decrease)
  (define-key eww-mode-map (kbd "0") #'text-scale-adjust))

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

;; discord RP
(use-package elcord
  :if (not (sailorfe/in-termux))
  :defer 3
  :config (elcord-mode 1))

;; --- custom commands --------------------------------------------------

(defun sailorfe/open-emacs-config ()
  "Open `user-emacs-directory` in Dired."
  (interactive)
  (dired user-emacs-directory))

(global-set-key (kbd "C-x c") #'sailorfe/open-emacs-config)

;; vterm project viewer
(use-package project
  :straight (:type built-in)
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
(use-package atomic-chrome
  :defer 3
  :config (atomic-chrome-start-server))

;; uuidgen
(use-package uuidgen
  :defer t)

(provide 'tools)
;;; tools.el ends here
