;;; settings.el --- Basic Settings -*- no-byte-compile: t; lexical-binding: t; -*-

(add-to-list 'default-frame-alist '(fullscreen . maximized))
(delete-selection-mode 1)
(window-divider-mode 1)

(custom-reevaluate-setting 'initial-scratch-message)
(setopt tab-bar-show 1)

(setq-default display-line-numbers-type t)
(dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
  (add-hook hook #'display-line-numbers-mode))

;; Set tabs to 4 spaces
(setq indent-tabs-mode nil
      tab-width 4)

;; Enable trailing whitespace highlighting
(setq whitespace-style '(face trailing tab-mark))
(global-whitespace-mode 1)

;; dired
(use-package dired
  :ensure nil
  :config (whitespace-mode 0)
  :hook (dired-mode . (lambda () (whitespace-mode 0))))

;; completion
(use-package icomplete
  :ensure nil
  :init
  (icomplete-mode)
  (fido-mode)
  :config
  (setq icomplete-prospects-height 1))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (orderless-matching-styles '(orderless-prefixes))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

;; font
(set-face-attribute 'default nil
                    :height 130 :weight 'normal :family "SauceCodePro Nerd Font")

;; theme
(use-package ef-themes
  :ensure t
  :init
  (ef-themes-take-over-modus-themes-mode 1)
  :bind
  (("<f5>" . modus-themes-rotate)
   ("C-<f5>" . modus-themes-select)
   ("M-<f5>" . modus-themes-load-random))
  :config
  (setq modus-themes-mixed-fonts nil)
  (setq modus-themes-italic-constructs nil)
  (let ((inhibit-redisplay t))
    (mapc #'disable-theme custom-enabled-themes)
    (modus-themes-load-theme 'ef-dream)))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :config
  (setq doom-modeline-vcs-max-length 128)
  (setq doom-modeline-env-version nil))

;; magit
(use-package magit
  :ensure t)

;; Precise/smoother scrolling
(unless (and (eq window-system 'mac)
             (bound-and-true-p mac-carbon-version-string))
  (setq pixel-scroll-precision-use-momentum nil)
  (pixel-scroll-precision-mode 1))

;; dired: Group directories first
(with-eval-after-load 'dired
  (let ((args "--group-directories-first -ahlv"))
    (when (or (eq system-type 'darwin) (eq system-type 'berkeley-unix))
      (if-let* ((gls (executable-find "gls")))
          (setq insert-directory-program gls)
        (setq args nil)))
    (when args
      (setq dired-listing-switches args))))

;; Enabled backups save your changes to a file intermittently
(setq make-backup-files t)
(setq vc-make-backup-files t)
(setq kept-old-versions 10)
(setq kept-new-versions 10)

;; startup buffer with dashboard
(use-package dashboard
  :ensure t
  :init
  (setq dashboard-startup-banner 'logo)
  (setq dashboard-center-content t)
  (setq dashboard-display-icons-p t)
  (setq dashboard-icon-type 'nerd-icons)
  (setq dashboard-items '((recents   . 5)
                          (projects  . 5)
                          (registers . 5)
                          (agenda    . 5)))
  :config
  (dashboard-setup-startup-hook))


;; nerd icons
(use-package nerd-icons
  :ensure t
  :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  (nerd-icons-font-family "Symbols Nerd Font Mono"))

(use-package nerd-icons-dired
  :ensure t
  :hook
  (dired-mode . nerd-icons-dired-mode))

(use-package nerd-icons-corfu
  :ensure t
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(provide 'settings)
