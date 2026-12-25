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

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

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

;;(unless my/chromeos-p
(when my/macos-p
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
    (markdown-ts-appear-wikilink-icon ""))

  ;; spellcheck flyspell-mode
  (add-hook 'markdown-ts-mode-hook (lambda ()
                                     (setq-local ispell-skip-region-alist
                                                 (append ispell-skip-region-alist
                                                         '(("```" . "```")
                                                           ("`" . "`"))))
                                     (flyspell-mode 1)))

  (with-eval-after-load 'markdown-ts-mode
    (dolist (face '(markdown-ts-code-block
                    markdown-ts-code-block-markup-hidden
                    markdown-ts-code-span))

      (when (facep face)
        (set-face-attribute
         face nil
         :family "JetBrains Mono"
         :foreground "#555555"
         :background "#eeeeee")))

    (when (facep 'markdown-ts-code-span)
      (set-face-attribute
       'markdown-ts-code-span nil
       :extend nil
       :box '(:line-width (4 . -1)
                          :color "#eeeeee"))))
  
  ;; Formatting shortcuts
  (with-eval-after-load 'markdown-ts-mode
    (evil-define-key '(normal insert visual) markdown-ts-mode-map

      (kbd "C-b")
      (lambda () (interactive) (markdown-ts-emphasize ?b))

      (kbd "C-i")
      (lambda () (interactive) (markdown-ts-emphasize ?i))

      (kbd "C-c s")
      (lambda () (interactive) (markdown-ts-emphasize ?s))

      (kbd "C-c c")
      (lambda () (interactive) (markdown-ts-emphasize ?c))

      (kbd "C-c SPC")
      (lambda () (interactive) (markdown-ts-emphasize ?\s)))
    )

  ;; Continue list
  (defun my/markdown-ts-return ()
    "Continue a Markdown list or exit an empty item."
    (interactive)
    (let* ((node (treesit-node-at
                  (save-excursion (back-to-indentation) (point))
                  'markdown))
           (in-code
            (and node
                 (treesit-parent-until
                  node
                  "\\`\\(?:fenced_code_block\\|indented_code_block\\)\\'"
                  t))))
      (cond
       (in-code
        (markdown-ts-newline))

       ((save-excursion
          (beginning-of-line)
          (looking-at-p
           "[ \t]*\\(?:[-+*]\\|[0-9]+[.)]\\)[ \t]+\\(?:\\[[ xX]\\]\\)?[ \t]*$"))
        (delete-region (line-beginning-position)
                       (line-end-position))
        (newline))

       (t
        (markdown-ts-insert-list-item)))))

  (with-eval-after-load 'markdown-ts-mode
    (evil-define-key 'insert markdown-ts-mode-map
      (kbd "RET") #'my/markdown-ts-return
      (kbd "M-RET") #'markdown-ts-newline)
    )

  ;; Emacs 31 assumes ATX headings end in a newline and skips their last
  ;; character when applying the heading face.
  (defun my/markdown-ts-fontify-final-heading-char (node &rest _)
    "Apply the heading face to the last character of NODE at end of buffer."
    (let ((end (treesit-node-end node)))
      (when (and (= end (point-max))
                 (not (eq (char-before end) ?\n)))
        (let* ((marker (treesit-node-child node 0))
               (level (cl-count ?# (treesit-node-text marker t)))
               (face (intern (format "markdown-ts-heading-%d" level))))
          (unless (memq face (ensure-list (get-text-property (1- end) 'face)))
            (font-lock-append-text-property (1- end) end 'face face))))))

  ;; Different heading sizes
  (with-eval-after-load 'markdown-ts-mode
    (advice-add 'markdown-ts--fontify-atx-heading :after
                #'my/markdown-ts-fontify-final-heading-char)
    (dolist (heading '((1 . 1.6)
                       (2 . 1.4)
                       (3 . 1.25)
                       (4 . 1.15)
                       (5 . 1.05)
                       (6 . 1.0)))
      (let ((face (intern
                   (format "markdown-ts-heading-%d"
                           (car heading)))))
        (when (facep face)
          (set-face-attribute face nil
                              :height (cdr heading)
                              :weight 'bold))))
    ))

;; Markdown mode for the chromebook
(when my/chromeos-p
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
    :hook (markdown-mode . markdown-appear-mode)))

;; Cursor Animation
(use-package lolipop-mode
  :ensure nil
  :if (and (eq system-type 'darwin)
           (display-graphic-p))
  :load-path "vendor/lolipop"
  :config
  (lolipop-mode 1))

(use-package doom-modeline
  :ensure t
  :custom
  (doom-modeline-height 25)
  (doom-modeline-bar-width 3)
  (doom-modeline-icon t)
  (doom-modeline-major-mode-icon nil)
  (doom-modeline-major-mode-color-icon nil)
  (doom-modeline-buffer-file-name-style 'relative-to-project)
  (doom-modeline-project-detection 'projectile)
  (doom-modeline-minor-modes nil)
  (doom-modeline-buffer-encoding nil)
  (doom-modeline-modal-icon t)
  (doom-modeline-vcs-max-length 20)
  (doom-modeline-word-count nil)
  :init
  (doom-modeline-mode 1))

(provide 'my-packages)
