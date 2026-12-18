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

;; Input --------------------------------
;; input methods
;; GeezIME input compatible Amharic
(require 'quail)

(quail-define-package
 "geez-ime" "Ethiopic" "ግዕዝ" t
 "GeezIME Amharic phonetic input method."
 nil t nil nil nil nil nil nil nil nil t)

(let ((families
       '(("h"  . ("ሀ" "ሁ" "ሂ" "ሃ" "ሄ" "ህ" "ሆ"))
         ("l"  . ("ለ" "ሉ" "ሊ" "ላ" "ሌ" "ል" "ሎ"))
         ("H"  . ("ሐ" "ሑ" "ሒ" "ሓ" "ሔ" "ሕ" "ሖ"))
         ("m"  . ("መ" "ሙ" "ሚ" "ማ" "ሜ" "ም" "ሞ"))
         ("s2" . ("ሠ" "ሡ" "ሢ" "ሣ" "ሤ" "ሥ" "ሦ"))
         ("r"  . ("ረ" "ሩ" "ሪ" "ራ" "ሬ" "ር" "ሮ"))
         ("s"  . ("ሰ" "ሱ" "ሲ" "ሳ" "ሴ" "ስ" "ሶ"))
         ("S"  . ("ሸ" "ሹ" "ሺ" "ሻ" "ሼ" "ሽ" "ሾ"))
         ("q"  . ("ቀ" "ቁ" "ቂ" "ቃ" "ቄ" "ቅ" "ቆ"))
         ("Q"  . ("ቐ" "ቑ" "ቒ" "ቓ" "ቔ" "ቕ" "ቖ"))
         ("b"  . ("በ" "ቡ" "ቢ" "ባ" "ቤ" "ብ" "ቦ"))
         ("v"  . ("ቨ" "ቩ" "ቪ" "ቫ" "ቬ" "ቭ" "ቮ"))
         ("t"  . ("ተ" "ቱ" "ቲ" "ታ" "ቴ" "ት" "ቶ"))
         ("c"  . ("ቸ" "ቹ" "ቺ" "ቻ" "ቼ" "ች" "ቾ"))
         ("h2" . ("ኀ" "ኁ" "ኂ" "ኃ" "ኄ" "ኅ" "ኆ"))
         ("n"  . ("ነ" "ኑ" "ኒ" "ና" "ኔ" "ን" "ኖ"))
         ("N"  . ("ኘ" "ኙ" "ኚ" "ኛ" "ኜ" "ኝ" "ኞ"))
         ("k"  . ("ከ" "ኩ" "ኪ" "ካ" "ኬ" "ክ" "ኮ"))
         ("K"  . ("ኸ" "ኹ" "ኺ" "ኻ" "ኼ" "ኽ" "ኾ"))
         ("w"  . ("ወ" "ዉ" "ዊ" "ዋ" "ዌ" "ው" "ዎ"))
         ("O"  . ("ዐ" "ዑ" "ዒ" "ዓ" "ዔ" "ዕ" "ዖ"))
         ("z"  . ("ዘ" "ዙ" "ዚ" "ዛ" "ዜ" "ዝ" "ዞ"))
         ("Z"  . ("ዠ" "ዡ" "ዢ" "ዣ" "ዤ" "ዥ" "ዦ"))
         ("y"  . ("የ" "ዩ" "ዪ" "ያ" "ዬ" "ይ" "ዮ"))
         ("d"  . ("ደ" "ዱ" "ዲ" "ዳ" "ዴ" "ድ" "ዶ"))
         ("j"  . ("ጀ" "ጁ" "ጂ" "ጃ" "ጄ" "ጅ" "ጆ"))
         ("g"  . ("ገ" "ጉ" "ጊ" "ጋ" "ጌ" "ግ" "ጎ"))
         ("T"  . ("ጠ" "ጡ" "ጢ" "ጣ" "ጤ" "ጥ" "ጦ"))
         ("C"  . ("ጨ" "ጩ" "ጪ" "ጫ" "ጬ" "ጭ" "ጮ"))
         ("P"  . ("ጰ" "ጱ" "ጲ" "ጳ" "ጴ" "ጵ" "ጶ"))
         ("x"  . ("ጸ" "ጹ" "ጺ" "ጻ" "ጼ" "ጽ" "ጾ"))
         ("x2" . ("ፀ" "ፁ" "ፂ" "ፃ" "ፄ" "ፅ" "ፆ"))
         ("f"  . ("ፈ" "ፉ" "ፊ" "ፋ" "ፌ" "ፍ" "ፎ"))
         ("p"  . ("ፐ" "ፑ" "ፒ" "ፓ" "ፔ" "ፕ" "ፖ"))))
      (labiovelars
       '(("q"  . ("ቈ" "ቊ" "ቋ" "ቌ" "ቍ"))
         ("Q"  . ("ቘ" "ቚ" "ቛ" "ቜ" "ቝ"))
         ("h2" . ("ኈ" "ኊ" "ኋ" "ኌ" "ኍ"))
         ("k"  . ("ኰ" "ኲ" "ኳ" "ኴ" "ኵ"))
         ("K"  . ("ዀ" "ዂ" "ዃ" "ዄ" "ዅ"))
         ("g"  . ("ጐ" "ጒ" "ጓ" "ጔ" "ጕ"))))
      (wa-forms
       '(("l"  . "ሏ") ("H"  . "ሗ") ("m"  . "ሟ") ("s2" . "ሧ")
         ("r"  . "ሯ") ("s"  . "ሷ") ("S"  . "ሿ") ("b"  . "ቧ")
         ("v"  . "ቯ") ("t"  . "ቷ") ("c"  . "ቿ") ("n"  . "ኗ")
         ("N"  . "ኟ") ("z"  . "ዟ") ("Z"  . "ዧ") ("d"  . "ዷ")
         ("j"  . "ጇ") ("T"  . "ጧ") ("C"  . "ጯ") ("P"  . "ጷ")
         ("x"  . "ጿ") ("f"  . "ፏ"))))

  ;; 1. Standard 7-order consonant rules (e, u, i, a, ie, [bare], o)
  (dolist (entry families)
    (let ((c (car entry))
          (f (cdr entry)))
      (quail-defrule (concat c "e")  (nth 0 f))
      (quail-defrule (concat c "u")  (nth 1 f))
      (quail-defrule (concat c "i")  (nth 2 f))
      (quail-defrule (concat c "a")  (nth 3 f))
      (quail-defrule (concat c "ie") (nth 4 f))
      (quail-defrule c               (nth 5 f))
      (quail-defrule (concat c "o")  (nth 6 f))))

  ;; 2. Full 5-order labiovelars (ue, ui, ua, uie, W)
  (dolist (entry labiovelars)
    (let ((c (car entry))
          (f (cdr entry)))
      (quail-defrule (concat c "ue")  (nth 0 f))
      (quail-defrule (concat c "ui")  (nth 1 f))
      (quail-defrule (concat c "ua")  (nth 2 f))
      (quail-defrule (concat c "uie") (nth 3 f))
      (quail-defrule (concat c "W")   (nth 4 f))))

  ;; 3. Standard -ua / -Wa labiovelars (e.g. lua -> ሏ, mua -> ሟ)
  (dolist (entry wa-forms)
    (quail-defrule (concat (car entry) "ua") (cdr entry))
    (quail-defrule (concat (car entry) "Wa") (cdr entry)))

  ;; 4. አ (Aleph) standalone vowel family
  (quail-defrule "a"  "አ")
  (quail-defrule "u"  "ኡ")
  (quail-defrule "i"  "ኢ")
  (quail-defrule "aa" "ኣ")
  (quail-defrule "ie" "ኤ")
  (quail-defrule "e"  "እ")
  (quail-defrule "o"  "ኦ")

  ;; 5. GeezIME punctuation & syllable separator
  (quail-defrule "'"  "")   ; Syllable separator (e.g. mel'ak -> መልአክ)
  (quail-defrule ":"  "፡")
  (quail-defrule "::" "።")
  (quail-defrule ","  "،")
  (quail-defrule ";"  "፤")
  (quail-defrule "-:" "፦"))

;; Set geez-ime as your default input method (toggle with C-\)
(setq default-input-method "geez-ime")
;; (setq default-input-method "ethiopic")
(global-set-key (kbd "C-\\") #'toggle-input-method)

;; Map the full አ (Aleph) family to modern Amharic phonetic keys
;; (with-eval-after-load 'ethiopic
;;   (let ((quail-current-package (assoc "ethiopic" quail-package-alist)))
;;     (quail-defrule "a" ?አ)
;;     (quail-defrule "u" ?ኡ)
;;     (quail-defrule "i" ?ኢ)
;;     (quail-defrule "aa" ?ኣ)
;;     (quail-defrule "ie" ?ኤ)
;;     (quail-defrule "E" ?ኤ)
;;     (quail-defrule "e" ?እ)
;;     (quail-defrule "o" ?ኦ)))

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

;; Keymaps --------------------------------
;; Global font size changes
(global-set-key (kbd "C-=") #'global-text-scale-adjust)
(global-set-key (kbd "C--") #'global-text-scale-adjust)
(global-set-key (kbd "C-0") #'global-text-scale-adjust)
(global-set-key (kbd "C-c f") #'find-file)
(global-set-key (kbd "C-c p") #'project-find-file)
(global-set-key (kbd "C-c b") #'consult-buffer)
(global-set-key (kbd "C-c s") #'consult-ripgrep)
(global-set-key (kbd "C-c r") #'consult-recent-file)
(global-set-key (kbd "C-c d") #'dired-jump)

;; Custom Commands --------------------------------
(defun reload-config ()
  "Reload Emacs configuration."
  (interactive)
  (load-file user-init-file)
  (message "Configuration reloaded!"))
(global-set-key (kbd "C-c r") #'reload-config)

;; Tree-sitter --------------------------------
(require 'treesit)

(add-to-list 'treesit-language-source-alist
             '(markdown
               "https://github.com/tree-sitter-grammars/tree-sitter-markdown"
               "split_parser" "tree-sitter-markdown/src"))

(add-to-list 'treesit-language-source-alist
             '(markdown-inline
               "https://github.com/tree-sitter-grammars/tree-sitter-markdown"
               "split_parser" "tree-sitter-markdown-inline/src"))

(dolist (lang '(markdown markdown-inline))
  (unless (treesit-language-available-p lang)
    (treesit-install-language-grammer lang)))

;; Packages --------------------------------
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

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(avy consult evil flash marginalia markdown-ts-appear orderless))
 '(package-vc-selected-packages
   '((ultra-scroll :url "https://github.com/jdtsmith/ultra-scroll"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
