;;; languages.el --- Lang Settings -*- no-byte-compile: t; lexical-binding: t; -*-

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

;; Python
(use-package python-ts-mode
  :ensure nil
  :commands python-ts-mode
  :init (add-to-list 'major-mode-remap-alist '(python-mode . python-ts-mode))
  :hook (python-ts-mode . eglot-ensure))

;; git
(use-package git-modes
  :commands (gitattributes-mode
             gitconfig-mode
             gitignore-mode)
  :mode (("/\\.gitignore\\'" . gitignore-mode)
         ("/info/exclude\\'" . gitignore-mode)
         ("/git/ignore\\'" . gitignore-mode)

         ("/\\.gitconfig\\'" . gitconfig-mode)
         ("/\\.git/config\\'" . gitconfig-mode)
         ("/modules/.*/config\\'" . gitconfig-mode)
         ("/git/config\\'" . gitconfig-mode)
         ("/\\.gitmodules\\'" . gitconfig-mode)
         ("/etc/gitconfig\\'" . gitconfig-mode)

         ("/\\.gitattributes\\'" . gitattributes-mode)
         ("/info/attributes\\'" . gitattributes-mode)
         ("/git/attributes\\'" . gitattributes-mode)))

;; HTML
;; Configure built-in sgml-mode to automatically enable
;; `sgml-electric-tag-pair-mode' in `html-mode' and `mhtml-mode', providing
;; automatic insertion of matching closing tags.
(use-package sgml-mode
  :ensure nil
  :commands (sgml-mode
             sgml-electric-tag-pair-mode)
  :hook ((html-mode mhtml-mode) . sgml-electric-tag-pair-mode))

;; YAML
(use-package yaml-ts-mode
  :ensure nil
  :commands yaml-ts-mode
  :mode (("\\.yaml\\'" . yaml-ts-mode)
         ("\\.yml\\'" . yaml-ts-mode)))

;; Dockerfile
(use-package dockerfile-ts-mode
  :ensure nil
  :commands dockerfile-ts-mode
  :mode ("Dockerfile\\'" . dockerfile-ts-mode))

;; CSV
(use-package csv-mode
  :commands (csv-mode
             csv-align-mode
             csv-guess-set-separator)
  :mode (("\\.csv\\'" . csv-mode)
         ("\\.tsv\\'" . csv-mode))
  :hook ((csv-mode . csv-align-mode)
         (csv-mode . csv-guess-set-separator))
  :init
  (setq csv-align-max-width 100)
  (setq csv-separators '("," ";" " " "|" "\t")))

;; Go
(use-package go-ts-mode
  :ensure nil
  :commands go-ts-mode
  :mode ("\\.go\\'" . go-ts-mode)
  :hook (go-ts-mode . eglot-ensure)
  :init
  (setq go-ts-indent-offset 4
        indent-tabs-mode nil))

;; Rust
(use-package rust-ts-mode
  :ensure nil
  :commands rust-ts-mode
  :mode ("\\.rs\\'" . rust-ts-mode)
  :init
  (setq rust-ts-indent-offset 2))

;; Terraform
(use-package hcl-mode
  :ensure t
  :commands hcl-mode
  :mode (("\\.tf\\'" . hcl-mode)
         ("\\.hcl\\'" . hcl-mode)))

(provide 'languages)
