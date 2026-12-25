# Contributing

Issues and pull requests are welcome. For a behavior change, include the Emacs version and a short reproduction or usage example when possible.

The Org files are the source of truth. Make configuration edits in `init.org` or `config/*.org`, then run `./setup.sh` to regenerate the Emacs Lisp files. Do not commit generated files or personal Emacs state.

Before opening a pull request, check that `./setup.sh` completes and that Emacs starts with the updated configuration. GitHub Actions checks a clean startup on Emacs 31.1.
