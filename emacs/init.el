;;; -*- lexical-binding: t -*-

;;------------------------------------------------
;; Package manager
;;------------------------------------------------

(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/"))
      )

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package)
  )
(eval-when-compile (require 'use-package))

;;------------------------------------------------
;; Import PATH from shell
;;------------------------------------------------

(use-package exec-path-from-shell
  :ensure t
  :if (memq window-system '(mac ns x pgtk))
  :config
  (exec-path-from-shell-initialize)
  )

;;------------------------------------------------
;; Basic settings
;;------------------------------------------------

(setq inhibit-startup-screen t)
(setq select-enable-clipboard t)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)

;;------------------------------------------------
;; Interface
;;------------------------------------------------

(require 'ls-lisp)

(setq ls-lisp-use-insert-directory-program nil)
(setq ls-lisp-use-string-collate nil)
(setq ls-lisp-dirs-first t)
(setq ls-lisp-ignore-case nil)
(setq dired-listing-switches "-lah")
(setq frame-resize-pixelwise t)
(setq ring-bell-function 'ignore)
(setq visible-bell t)
(setq scroll-conservatively 101)
(setq scroll-margin 6)
(setq global-auto-revert-non-file-buffers t)
(setq use-short-answers t)
(setq completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)
(setq read-buffer-completion-ignore-case t)
(setq minibuffer-visible-completions t)
(setq completion-auto-select 'second-tab)
(setq completion-eager-update t)
(setq completions-detailed t)
(setq completions-group t)
(setq completion-styles '(basic partial-completion substring))
(setq c-default-style "java")
(setq display-line-numbers-type 'relative)

(setq-default tab-width 4)
(setq-default indent-tabs-mode nil)

;; Fix line numbers font size on some themes.
(add-hook 'enable-theme-functions
          (lambda (_theme)
            ;; Right line number font size for all themes
            (set-face-attribute 'line-number nil :inherit 'default :height 1.0)
            (set-face-attribute 'line-number-current-line nil :inherit 'line-number :height 1.0)

            ;; Less annoying pait symbols highlighting
            (set-face-attribute 'show-paren-match nil
                                :background 'unspecified
                                :foreground 'unspecified
                                :weight 'bold
                                )))

(global-display-line-numbers-mode 1)
(column-number-mode 1)
(delete-selection-mode 1)
(global-superword-mode t)
(electric-pair-mode 1)
(global-auto-revert-mode 1)
(savehist-mode 1)
(recentf-mode 1)

(setq make-backup-files nil)
(setq auto-save-default nil)

;;------------------------------------------------
;; Keybinds
;;------------------------------------------------

(setq compile-command "")
(global-set-key (kbd "C-x m") 'compile)
(global-set-key (kbd "C-c e") 'treemacs)

(when (fboundp 'windmove-default-keybindings)
  (windmove-default-keybindings))

;;------------------------------------------------
;; Vendored
;;------------------------------------------------

(add-to-list 'custom-theme-load-path (expand-file-name "vendor/themes" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "vendor/modes" user-emacs-directory))

(require 'odin-mode)

;; Packages

(use-package multiple-cursors
  :ensure t
  :bind (("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c m a" . mc/mark-all-like-this)
         ("C-c m l" . mc/edit-lines))
  :config
  (dolist (cmd '(c-electric-colon
                 c-electric-semi&comma
                 c-electric-brace
                 c-electric-paren
                 c-electric-lt-gt
                 c-electric-slash))
    (add-to-list 'mc/cmds-to-run-for-all cmd)))

(use-package eglot
  :ensure nil
  :config
  (add-to-list 'eglot-ignored-server-capabilities :inlayHintProvider)
  (put 'eglot-flymake-backend 'flymake-always-safe t)
  :bind (:map eglot-mode-map
              ("C-c C-l f" . eglot-format)
              ("C-c C-l F" . eglot-format-buffer)
              ("C-c C-l r" . eglot-rename)
              ("C-c C-l i" . eglot-inlay-hints-mode)
              ("C-c C-l d" . eglot-find-declaration)))

(require 'ansi-color)
(defun endless/colorize-compilation ()
  "Colorize from `compilation-filter-start' to `point'."
  (let ((inhibit-read-only t))
    (ansi-color-apply-on-region
     compilation-filter-start (point)
     )
    )
  )

(add-hook 'compilation-filter-hook
          #'endless/colorize-compilation)

(use-package corfu
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t))

(use-package which-key
  :config
  (which-key-mode 1))

;; (evil-mode 1)

;;------------------------------------------------
;; Post-config
;;------------------------------------------------

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)
