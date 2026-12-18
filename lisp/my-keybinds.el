;;; my-keymaps.el -*- lexical-binding: t; -*-
;; Global font size changes
(global-set-key (kbd "C-=") #'global-text-scale-adjust)
(global-set-key (kbd "C--") #'global-text-scale-adjust)
(global-set-key (kbd "C-0") #'global-text-scale-adjust)

(global-set-key (kbd "C-c p") #'projectile-command-map)
(global-set-key (kbd "C-c f") #'projectile-find-file)
(global-set-key (kbd "C-c p") #'projectile-command-map)
(global-set-key (kbd "C-c b") #'projectile-switch-to-buffer)
(global-set-key (kbd "C-c s") #'consult-ripgrep)
(global-set-key (kbd "C-c r") #'projectile-recentf)
(global-set-key (kbd "C-c d") #'dired-jump)

;; IME Keymaps
(global-set-key (kbd "C-\\") #'toggle-input-method)

(provide 'my-keybinds)
