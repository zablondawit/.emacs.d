;;; treesitter.el -*- lexical-binding: t; -*-
;; Tree-sitter --------------------------------
(require 'treesit)

(unless my/chromeos-p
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
      (treesit-install-language-grammer lang))))


(provide 'my-treesitter)
