; Source - https://stackoverflow.com/a/74755446
; Posted by nasurogor
; Retrieved 2026-08-25, License - CC BY-SA 4.0

;; for newer org-mode not all org files are found automatically
;; https://github.com/kaushalmodi/ox-hugo/discussions/632
(setq org-id-extra-files (directory-files-recursively default-directory "\.org$"))

(defvar my/package-archives
  (list
   (cons "melpa-stable" "https://stable.melpa.org/packages/")
   (cons "melpa" "https://melpa.org/packages/")
   (cons "gnu" "https://elpa.gnu.org/packages/")))

(defvar my/packages-to-install-vc '("https://github.com/ahoermann/ox-hugo.git"))
(defvar my/packages-to-install '(tomelr))

(defun my/designate-package-site (site)
  (message "Designating package site %s => %s" (car site) (cdr site))
  (add-to-list 'package-archives site t))

(defun my/designate-package-sites ()
  (message "Designating package sites")
  (mapcar #'my/designate-package-site my/package-archives))


(defun my/install-package (pkg)
  (message "Installing package %s" pkg)
  (ignore-errors (package-install pkg)))


(setq original-y-or-n-p 'y-or-n-p)
(defalias 'original-y-or-n-p (symbol-function 'y-or-n-p))
(defun default-yes-sometimes (prompt)
  (if (or
       (string-match "Overwrite previous checkout for package" prompt)
       )
      t
    (original-y-or-n-p prompt)))
(defalias 'yes-or-no-p 'default-yes-sometimes)
(defalias 'y-or-n-p 'default-yes-sometimes)

(defun my/install-package-vc (pkg)
    (message "Installing package %s, overwriting latest checkout" pkg)
    (ignore-errors (package-vc-install pkg))
  )

(when (locate-library "package")
  (require 'package)
  (my/designate-package-sites)
  (package-initialize)
  (unless package-archive-contents (package-refresh-contents))
  (mapcar #'my/install-package my/packages-to-install))


(mapcar #'my/install-package-vc my/packages-to-install-vc)

(defun my/batch-ox-hugo-file (file)
  (message "Exporting org subtrees to hugo from %s" file)
  (let ((all-subtrees t)
    (any-visibility nil))
    (with-current-buffer (find-file-noselect file)
      (org-hugo-export-wim-to-md all-subtrees any-visibility))))

(defun my/batch-ox-hugo-directory (directory)
  (message "Exporting all org subtrees in all files in %s" directory
  (let ((default-directory (expand-file-name directory)))
    (mapcar #'my/batch-ox-hugo-file
        (file-expand-wildcards "*.org")))))

(my/batch-ox-hugo-directory default-directory)
