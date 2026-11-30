;;; init-completion.el --- Completion framework configuration -*- lexical-binding: t; -*-

(require 'init-packages)

;; ---------------------------------------------------------------------------
;; Minibuffer completion: Vertico + Orderless + Marginalia + Consult
;; ---------------------------------------------------------------------------
(hx/install-packages 'vertico 'orderless 'marginalia 'consult 'savehist)

(require 'vertico)
(vertico-mode 1)
(setq vertico-cycle t)

(require 'orderless)
(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides '((file (styles partial-completion))))

(require 'marginalia)
(marginalia-mode 1)

(require 'consult)
;; Replace M-x and common navigation bindings
;; M-x: keep smex (works with Vertico completion)
(global-set-key (kbd "C-x b") #'consult-buffer)
(global-set-key (kbd "C-x 4 b") #'consult-buffer-other-window)
(global-set-key (kbd "C-x 5 b") #'consult-buffer-other-frame)
(global-set-key (kbd "M-y") #'consult-yank-pop)
(global-set-key (kbd "M-g g") #'consult-goto-line)
(global-set-key (kbd "M-g M-g") #'consult-goto-line)
(global-set-key (kbd "C-s") #'consult-line)
(global-set-key (kbd "C-c k") #'consult-ripgrep)

;; Persist minibuffer/history state across sessions
(savehist-mode 1)

;; ---------------------------------------------------------------------------
;; In-buffer completion: Corfu + Cape  (replaces company-mode)
;; ---------------------------------------------------------------------------
(hx/install-packages 'corfu 'cape 'kind-icon)

(require 'corfu)
(customize-set-variable 'corfu-auto t)
(customize-set-variable 'corfu-auto-delay 0.2)
(customize-set-variable 'corfu-auto-prefix 2)
(customize-set-variable 'corfu-quit-at-boundary 'separator)
(customize-set-variable 'corfu-quit-no-match t)
(customize-set-variable 'corfu-preview-current nil)
(customize-set-variable 'corfu-on-exact-match 'insert)
(global-corfu-mode 1)

;; Icons in the completion popup
(require 'kind-icon)
(add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter)

;; Extra completion sources via Cape (dabbrev + files) on top of any LSP/programming CAPF
(require 'cape)
(add-hook 'completion-at-point-functions #'cape-dabbrev)
(add-hook 'completion-at-point-functions #'cape-file)

;; Corfu in minibuffer (guarded; complements Vertico for eval-expression etc.)
(defun hx/corfu-enable-in-minibuffer ()
  (when (where-is-internal #'completion-at-point (list (current-local-map)))
    (setq-local corfu-auto nil)
    (corfu-mode 1)))
(add-hook 'minibuffer-setup-hook #'hx/corfu-enable-in-minibuffer)

(provide 'init-completion)
;;; init-completion.el ends here