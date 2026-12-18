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

(provide 'my-commands)
