;;; languages.el --- Lang Settings -*- no-byte-compile: t; lexical-binding: t; -*-

;; Markdown
(use-package markdown-mode
  :commands (gfm-mode
             gfm-view-mode
             markdown-mode
             markdown-view-mode)
  :mode (("\\.markdown\\'" . markdown-mode)
         ("\\.md\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode))
  :bind
  (:map markdown-mode-map
        ("C-c C-e" . markdown-do)))

;; Eglot
;; ref: https://www.jamescherti.com/emacs-eglot-performance
(use-package eglot
  :ensure nil
  :init
  (setq eglot-autoshutdown t
        eglot-sync-connect nil
        eglot-events-buffer-config '(:size 0 :format short)
        eglot-max-file-watches 5000
        eglot-report-progress nil
        eglot-code-action-indications nil)
  (setq read-process-output-max (* 1024 1024))
  :commands
  (eglot-ensure
   eglot-format-buffer)
  :config
  (add-to-list 'eglot-ignored-server-capabilites :documentOnTypeFormattingProvider)
  (add-to-list 'eglot-ignored-server-capabilites :inlayHintProvider)
  (add-to-list 'eglot-ignored-server-capabilites :documentHighlightProvider)
  (add-to-list 'eglot-ignored-server-capabilites :semanticTokensProvider))

;; Python
;; Set treesitter mode as default
(add-to-list 'major-mode-remap-alist '(python-mode . python-ts-mode))
(add-hook 'python-ts-mode-hook #'eglot-ensure)
;; Use pyrefly lsp
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((python-ts-mode) . ("pyrefly" "lsp"))))

(provide 'languages)
