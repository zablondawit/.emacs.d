;;; my-keymaps.el -*- lexical-binding: t; -*-
;; Global font size changes
(global-set-key (kbd "C-=") #'global-text-scale-adjust)
(global-set-key (kbd "C--") #'global-text-scale-adjust)
(global-set-key (kbd "C-0") #'global-text-scale-adjust)
(global-set-key (kbd "C-c f") #'find-file)
(global-set-key (kbd "C-c p") #'projectile-command-map)
(global-set-key (kbd "C-c b") #'consult-buffer)
(global-set-key (kbd "C-c s") #'consult-ripgrep)
(global-set-key (kbd "C-c r") #'consult-recent-file)
(global-set-key (kbd "C-c d") #'dired-jump)

;; IME Keymaps
(global-set-key (kbd "C-\\") #'toggle-input-method)

(provide 'my-keybinds)
