;;; init.el -*- lexical-binding: t; -*-
(require 'package)

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)

(setq use-package-always-ensure t)

(prefer-coding-system 'utf-8)
(set-face-attribute 'default nil
                    :family "JetBrains Mono"
                    :height 180)
(when (display-graphic-p)
  (set-fontset-font t 'ethiopic
                    (font-spec :family "Noto Sans Ethiopic")))
(setq-default line-spacing 0.15)

;; input methods
(setq default-input-method "ethiopic")
(global-set-key (kbd "C-\\") #'toggle-input-method)

;; Theme
(load-theme 'modus-operandi t)

(set-fringe-mode 8)
(column-number-mode 1)
(global-hl-line-mode 1)

;; mode-line
(dolist (face '(mode-line-active mode-line-inactive))
  (set-face-attribute face nil :height 180))

(setq scroll-margin 5
      scroll-conservatively 101
      scroll-preserve-screen-position nil
      fast-but-impercise-scrolling nil)

;; Titlebar
(when (eq system-type 'darwin)
  (setq ns-use-proxy-icon nil
        frame-title-format "%b")
  (add-to-list 'default-frame-alist
               '(ns-transparent-titlebar . t)))

;; Appearance
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode 1)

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

;; Backup & Autosave files
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory))))

;; Keymaps
;; Global font size changes
(global-set-key (kbd "C-=") #'global-text-scale-adjust)
(global-set-key (kbd "C--") #'global-text-scale-adjust)
(global-set-key (kbd "C-0") #'global-text-scale-adjust)
(global-set-key (kbd "C-c d") #'global-text-scale-adjust)

;; Custom Commands
(defun reload-config ()
  "Reload Emacs configuration."
  (interactive)
  (load-file user-init-file)
  (message "Configuration reloaded!"))
(global-set-key (kbd "C-c r") #'reload-config)

;; Packages
(use-package vertico
  :ensure t
  :custom
  (vertico-count 12)
  (vertico-cycle t)
  :bind (:map vertico-map
              ("C-n" . vertico-next)
              ("C-p" . vertico-previous))
  :init
  (vertico-mode 1))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides
   '((file (styles partial-completion))))
  (Orderless-matching-styles
   '(orderless-literal
     orderless-regexp
     orderless-flex)))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

(use-package consult
  :ensure t
  :custom
  (consult-preview-key '(:debounce 0.2 any)))

(use-package savehist
  :init
  (savehist-mode 1))

(recentf-mode 1)

(defvar evil-mode-buffers nil)
(use-package evil
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-C-i-jump nil
        evil-undo-system 'undo-redo)
  :config
  (evil-mode 1)
  ;; visual wrapped lines navigation
  (define-key evil-normal-state-map
              (kbd "j") #'evil-next-visual-line)
  (define-key evil-normal-state-map
              (kbd "k") #'evil-previous-visual-line))

;; Evil Collection
(use-package evil-collection
  :ensure t
  :after evil
  :config
  (evil-collection-init))

;; Evil configuration
(with-eval-after-load 'evil
  (setq-default evil-scroll-count 8))
(with-eval-after-load 'evil
  (evil-set-leader '(normal visual motion) (kbd "SPC")))
(evil-define-key 'normal 'global
  (kbd "<leader>wd") #'delete-window
  (kbd "<leader>bd") #'kill-current-buffer)
(evil-define-key '(normal visual motion) 'global
  (kbd "<leader>ff") #'find-file
  (kbd "<leader>fb") #'consult-buffer
  (kbd "<leader>fr") #'consult-recent-file
  (kbd "<leader>fg") #'consult-ripgrep)

(use-package ultra-scroll
  :ensure nil
  :vc (:url "https://github.com/jdtsmith/ultra-scroll")
  :init
  (setq scroll-margin 5
        scroll-conservatively 101
        scroll-preserve-screen-position nil)
  ;;:if (display-graphic-p)
  :config
  (ultra-scroll-mode 1))

(use-package avy
  :ensure t
  :after evil
  :custom
  (avy-timeout-seconds 0.25)
  (avy-background nil)
  (avy-all-windows nil)
  (avy-style 'at-full)
  (avy-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
  :config
  (evil-define-key '(normal visual) 'global
    ;;(kbd "<leader>s") #'avy-goto-char-timer
    (kbd "<leader>fsc") #'avy-goto-char-2
    (kbd "<leader>fsl") #'avy-goto-line
    (kbd "<leader>fsw") #'avy-goto-word-1
    (kbd "<leader>fj") #'avy-goto-word-0))

;; Dired
(use-package dired
  :ensure nil
  :custom
  (dired-listing-switches "-alh")
  (dired-dwin-target t)
  (dired-kill-when-opening-new-dired-buffer t)
  (delete-by-moving-to-trash t)
  :hook
  (dired-mode-hook . dired-hide-details-mode)
  :config
  (require 'dired-x))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(avy consult evil flash marginalia orderless))
 '(package-vc-selected-packages
   '((ultra-scroll :url "https://github.com/jdtsmith/ultra-scroll"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
