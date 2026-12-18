;;; my-commands.el -*- lexical-binding: t; -*-

(defun reload-config ()
  "Reload Emacs configuration."
  (interactive)
  (load-file user-init-file)
  (message "Configuration reloaded!"))
(global-set-key (kbd "C-c r") #'reload-config)

;; (defun my-reset-font-size ()
;;   (dolist (buffer (buffer-list))
;;     (with-current-buffer buffer
;;       (text-scale-mode -1)))

(defun reset-font-size ()
  "Rest Font-size for buffers"
  (interactive)
  (message "Hello, Font Size"))

(defun my/markdown-padding ()
  (let ((padding (propertize " " 'display
                             '(space :width (12)))))
    (setq-local line-prefix padding
                wrap-prefix padding)))
(add-hook 'markdown-mode-hook #'my/markdown-padding)
(add-hook 'markdown-ts-mode-hook #'my/markdown-padding)

(provide 'my-commands)
