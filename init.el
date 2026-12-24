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

(defconst my/macos-p
  (eq system-type 'darwin))
(defconst my/linux-p
  (eq system-type 'gnu/linux))
(defconst my/chromeos-p
  (and my/linux-p
       (file-directory-p "/mnt/chromeos"))
  "Weather Emacs is running inside ChromeOS.")

;; Load Modules
(require 'my-themes)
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
 '(custom-safe-themes
   '("5c7720c63b729140ed88cf35413f36c728ab7c70f8cd8422d9ee1cedeb618de5"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1"
     "615d8f3208b19161ada77e155beaca0678a35abb182ceae87e26660ecbca04d5"
     "833ddce3314a4e28411edf3c6efde468f6f2616fc31e17a62587d6a9255f4633"
     "d9a5bf780496ecf14f3bc201ba38f07de5d102468cb126143cdaa643bdb8eee0"
     "8cb916406dfe65fef4ba0ebcdac2fbb50b2fe5595069cf21731feede812351cf"
     "4699fc4ecd6864097e1d0f7419405a00f978d82c8f97e6891d786d9ef9857262"
     default))
 '(package-selected-packages
   '(avy consult doom-modeline doom-themes evil-collection general
         marginalia markdown-appear markdown-mode orderless projectile
         ultra-scroll vertico))
 '(package-vc-selected-packages
   '((markdown-appear :url "https://github.com/mcwitt/markdown-appear")
     (smear-cursor :url "https://github.com/conao3/smear-cursor.el")
     (ultra-scroll :url "https://github.com/jdtsmith/ultra-scroll"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
