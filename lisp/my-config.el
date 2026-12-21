;;; my-config.el -*- lexical-binding: t; -*-
;; Font
(prefer-coding-system 'utf-8)
(set-face-attribute 'default nil
                    :family "JetBrains Mono"
                    :height 180)
(when (display-graphic-p)
  (set-fontset-font t 'ethiopic
                    (font-spec :family "Noto Sans Ethiopic")))
(setq-default line-spacing 0.15)
(setq text-scale-mode-step 1.1)

;; Input --------------------------------
;; Set geez-ime as your default input method (toggle with C-\)
(setq default-input-method "geez-ime")

;; Appearance --------------------------------
;; Theme
(load-theme 'modus-operandi t)

(set-fringe-mode 8)
(column-number-mode 1)
(global-hl-line-mode 1)

;; Titlebar
(when (eq system-type 'darwin)
  (setq ns-use-proxy-icon nil
        frame-title-format "%b")
  (add-to-list 'default-frame-alist
               '(ns-transparent-titlebar . t)))
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode 1)

;; mode-line
(dolist (face '(mode-line-active mode-line-inactive))
  (set-face-attribute face nil :height 180))
(when my/chromeos-p
  (dolist (face '(mode-line-active mode-line-inactive))
    (set-face-attribute face nil :height 140)))

(setq scroll-margin 5
      scroll-conservatively 101
      scroll-preserve-screen-position nil
      fast-but-impercise-scrolling nil)

(setq inhibit-startup-screen t
      inhibit-startup-message t
      initial-scratch-message nil
      ring-bell-function 'ignore
      use-dialog-box nil)

(setq-default indent-tabs-mode nil
              tab-width 2
              display-line-numbers 'relative)

(electric-pair-mode 1)
(setq electric-pair-delete-adjecent-pairs t
      electric-pair-skip-self t)

(delete-selection-mode 1)
(save-place-mode 1)
(recentf-mode 1)
(winner-mode 1)
(which-key-mode 1)

;; Backup & Autosave files --------------------------------
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory))))

;; Continuation Indicator
(defface my-wrap-indicator
  '((t :foreground "#aaaaaa"))
  "Subtle line-wrap indicator.")

(set-fringe-bitmap-face 'left-curly-arrow 'my-wrap-indicator)
(set-fringe-bitmap-face 'right-curly-arrow 'my-wrap-indicator)

(provide 'my-config)
