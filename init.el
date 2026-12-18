;;; init.el -*- lexical-binding: t; -*-
(require 'package)

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; Load Modules Directory
(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))

;; Load Modules
(require 'my-treesitter)
(require 'my-languages)
(require 'my-commands)
(require 'my-packages)
(require 'my-keybinds)
(require 'my-config)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(avy consult evil flash marginalia markdown-ts-appear orderless
         smear-cursor))
 '(package-vc-selected-packages
   '((smear-cursor :url "https://github.com/conao3/smear-cursor.el")
     (ultra-scroll :url "https://github.com/jdtsmith/ultra-scroll"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
