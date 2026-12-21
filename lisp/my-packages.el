;;; my-packages.el -*- lexical-binding: t; -*-
;;; EVIL ------------------------------------------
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
  ;; up/down navigation visual wrapped lines navigation
  (evil-define-motion my/evil-next-line (count)
    :type line
    (if count
        (evil-next-line count)
      (evil-next-visual-line 1)))

  (evil-define-motion my/evil-previous-line (count)
    :type line
    (if count
        (evil-previous-line count)
      (evil-previous-visual-line 1)))

  (define-key evil-normal-state-map
              (kbd "j") #'my/evil-next-line)

  (define-key evil-normal-state-map
              (kbd "k") #'my/evil-previous-line)
  ;; (evil-set-leader '(insert emacs) (kbd "C-SPC"))
  )

(with-eval-after-load 'evil
  (evil-set-leader '(normal visual motion) (kbd "SPC")))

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
  (kbd "<leader>ff") #'projectile-find-file
  (kbd "<leader>N") #'projectile-dired
  (kbd "<leader>fb") #'projectile-switch-to-buffer
  (kbd "<leader>fr") #'projectile-recentf
  (kbd "<leader>fg") #'consult-ripgrep)
(with-eval-after-load 'evil
  (when my/chromeos-p
    (define-key evil-motion-state-map
                (kbd "C-u") #'evil-scroll-up)))
;;; END-EVIL ------------------------------------------

(use-package projectile
  :ensure t
  :demand t
  :custom
  (projectile-project-search-path
   (cond
    (my/chromeos-p
     '("~/Work/" "~/Documents/Obsidian/brain/"))
    (my/macos-p
     '("~/Work/" "~/Documents/Obsidian/brain/"))))
  (projectile-completion-system 'default)
  (projectile-switch-project-action #'projectile-dired)
  :config
  (projectile-mode 1))

(use-package general
  :ensure t
  :after evil
  :config
  (general-override-mode)

  (general-create-definer my/leader-keys
    :states '(normal visual motion insert emacs)
    :keymaps 'override
    :prefix "<leader>")

  (my/leader-keys
    "p" '(:ignore t :which-key "project")
    "pp" '(projectile-command-map :which-key "projectile command")
    "pf" '(project-find-file :which-key "find file")))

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
   '((file (styles orderless partial-completion))))
  (orderless-matching-styles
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

(with-eval-after-load 'consult
  (setq consult-project-function
        (lambda (_)
          (when (projectile-project-p)
                 (projectile-project-root)))))

(use-package savehist
  :init
  (savehist-mode 1))

(recentf-mode 1)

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

(unless my/chromeos-p
  (use-package markdown-ts-mode
               :ensure nil
               :mode "\\.md\\'"
               :custom
               (markdown-ts-hide-markup t)
               (markdown-ts-fontify-code-blocks-natively t)
               (markdown-ts-inline-images t)
               :hook
               (markdown-ts-mode . visual-line-mode))

  (use-package markdown-ts-appear
               :ensure t
               :hook
               (markdown-ts-mode . markdown-ts-appear-mode)
               :custom
               (markdown-ts-appear-link-icon "")
               (markdown-ts-appear-image-icon "")
               (markdown-ts-appear-wikilink-icon "")))

(use-package markdown-mode
  :ensure t
  :if my/chromeos-p
  :mode ("\\.md\\'" . markdown-mode)
        ("\\.markdown\\'" . markdown-mode)
  :hook (markdown-mode . font-lock-mode)
  :custom
  (markdown-fontify-code-blocks-natively t)
  (markdown-hide-markup t)
  (markdown-indent-on-enter 'new-item))

(use-package markdown-appear
  :if my/chromeos-p
  :ensure nil
  :vc (:url "https://github.com/mcwitt/markdown-appear")
  :hook (markdown-mode . markdown-appear-mode))

(use-package lolipop-mode
  :ensure nil
  :if (and (eq system-type 'darwin)
           (display-graphic-p))
  :load-path "vendor/lolipop"
  :config
  (lolipop-mode 1))

(provide 'my-packages)
