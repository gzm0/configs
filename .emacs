;;;; Base emacs config

;; No startup screen

(setq inhibit-startup-screen t)

;; Font size to 12pt (= 120/10).
(set-face-attribute 'default nil :height 120)

;; Remove tool bar
(tool-bar-mode -1)
(menu-bar-mode -1)

;; Enable column-number-mode

(setq column-number-mode t)

;;;; Package managment

(require 'package)

;; List of required packages
(setq package-list '(
   ;; productivity
   magit
   ws-butler
   project

   ;; language modes
   scala-mode
   rust-mode
   markdown-mode
   yaml-mode
   php-mode
   typescript-mode
   dockerfile-mode
   go-mode
   protobuf-mode
   terraform-mode
   bazel
   prettier
   jinja2-mode
   python-black
))

;; Setup Melpa
(add-to-list 'package-archives
             '("melpa" . "http://melpa.org/packages/") t)

;; Setup package
(package-initialize)

;; Fetch package list
(unless package-archive-contents
  (package-refresh-contents))

;; Install the missing packages
(dolist (package package-list)
  (unless (package-installed-p package)
    (package-install package)))

;;;; Package config

;; project-find-file

(global-set-key (kbd "C-x t") 'project-find-file) ; bind to C-x t

;; magit

(global-set-key (kbd "C-x g") 'magit-status) ; bind to C-x g

;; rust-mode

(require 'rust-mode)
(setq rust-format-on-save t)
(define-key rust-mode-map (kbd "C-c C-c") 'rust-compile)
(define-key rust-mode-map (kbd "C-c C-r") 'rust-run)

;; ws-butler
(require 'ws-butler)
(ws-butler-global-mode)

;; js mode config
(setq js-indent-level 2)
(setq typescript-indent-level 2)
(add-hook 'after-init-hook #'global-prettier-mode)

; never tabs
(setq indent-tabs-mode nil)

;;;; File extension config
(add-to-list 'auto-mode-alist '("\\.json5\\'" . javascript-mode))
(add-to-list 'auto-mode-alist '("\\.cjs\\'" . javascript-mode))
(add-to-list 'auto-mode-alist '("\\.mjs\\'" . javascript-mode))
