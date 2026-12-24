#!/bin/bash
# Generate the Emacs Lisp files from the literate configuration.

set -euo pipefail

orgmacs_emacs=${ORGMACS_EMACS:-emacs}
if ! command -v "$orgmacs_emacs" >/dev/null 2>&1; then
    printf '%s\n' 'Emacs is required to set up OrgMacs.' >&2
    exit 1
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

"$orgmacs_emacs" -Q --script /dev/stdin <<'ELISP'
(progn
  (require 'ob-tangle)
  (let ((modules (directory-files "config" t "\\.org\\'")))
    (unless modules
      (error "No Org configuration files found in config/"))
    (dolist (source (cons "init.org" modules))
      (let ((expected-files (if (equal source "init.org")
                                '("init.el" "early-init.el")
                              (list (concat (file-name-sans-extension source)
                                            "-config.el"))))
            (generated-files (org-babel-tangle-file source)))
        (dolist (expected expected-files)
          (unless (member (expand-file-name expected) generated-files)
            (error "%s did not generate %s" source expected)))))))
ELISP

printf '\n%s\n' 'OrgMacs configuration generated. Start or restart Emacs to load it.'
