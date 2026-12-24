;;; my-themes.el -*- lexical-binding: t; -*-
;; (defvar my/light-theme 'solarized-selenized-white)
;; (defvar my/dark-theme 'modus-vivendi)
(defvar my/light-theme 'doom-one-light)
(defvar my/dark-theme 'doom-one)

(defun my/toggle-theme ()
  "Toggle between my light and dark themes."
  (interactive)
  (let ((next-theme
         (if (memq my/dark-theme custom-enabled-themes)
             my/light-theme
           my/dark-theme)))
    (mapc #'disable-theme custom-enabled-themes)
    (load-theme next-theme t)))

(provide 'my-themes)

