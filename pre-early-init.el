;;; pre-early-init.el --- Pre Early Init -*- no-byte-compile: t; lexical-binding: t; -*-

;; Optimization: Disabling site-run-file and inhibit-default-init
(setq site-run-file nil)
(setq inhibit-default-init t)

;;; Reducing clutter in ~/.emacs.d by redirecting files to ~/.cache/emacs
(setq user-emacs-directory (expand-file-name "emacs/" (xdg-cache-home)))
(setq package-user-dir (expand-file-name "elpa" user-emacs-directory))
