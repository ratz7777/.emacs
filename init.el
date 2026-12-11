;; -*- lexical-binding: t;-*-
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file :no-error-if-file-is-missing)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

(menu-bar-mode -1)
(tool-bar-mode -1)

(setq inhibit-startup-screen t)

(let ((backup-dir (expand-file-name "backups/" user-emacs-directory)))
  (make-directory backup-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir))
	auto-save-file-name-transforms `((".*" ,backup-dir t))
	backup-by-copying t))

(setq native-comp-async-report-warnings-errors 'silent)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(defvar my/saved-default-font-height nil)

(savehist-mode 1)
(dolist (var '(compile-command my/saved-default-font-height))
  (add-to-list 'savehist-additional-variables var))

(add-hook 'kill-emacs-hook
	  (lambda()
	    (setq my/saved-default-font-height (face-attribute 'default :height))))

(add-hook 'emacs-startup-hook
          (lambda ()
            (when (numberp my/saved-default-font-height)
              (set-face-attribute 'default nil :height my/saved-default-font-height))))
