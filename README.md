# OrgMacs

![OrgMacs — a literate Emacs IDE](docs/orgmacs-cover.jpg)

[![Emacs CI](https://github.com/abhishekamralkar/orgmacs/actions/workflows/config.yml/badge.svg?branch=main)](https://github.com/abhishekamralkar/orgmacs/actions/workflows/config.yml)

A literate Emacs setup for project navigation, coding, and debugging. OrgMacs brings together Eglot, Tree-sitter, Company, Helm, Magit, Dired, and the Ef Owl theme in a keyboard-driven workspace.

[Get started](#quick-start) · [Project workflow](#project-workflow) · [Language tools](#language-tools) · [Configuration](#configuration)

## Quick start

Use GNU Emacs 31.1 or newer and Git. The CI workflow checks clean startup on Emacs 31.1. Native Tree-sitter modes need an Emacs build with Tree-sitter support and a C/C++ compiler for grammar installation.

Clone OrgMacs into its own profile directory to try it alongside another Emacs setup:

```sh
git clone https://github.com/abhishekamralkar/orgmacs.git
cd orgmacs
./setup.sh
emacs --init-directory="$PWD"
```

The first launch installs Lisp packages from the configured archives. If your Emacs executable is outside your shell's `PATH`, set `ORGMACS_EMACS` when running `setup.sh`.

For code, OrgMacs prefers [Monaspace Neon](https://github.com/githubnext/monaspace) and uses Monaspace Radon for comments. Avenir Next is preferred for interface text. These fonts are optional. For Nerd Font icons, run `M-x nerd-icons-install-fonts` inside Emacs.

## Project workflow

Open a file in a Git checkout, then use these project commands:

| Shortcut | Action |
| --- | --- |
| `C-x p p` | Switch projects and choose an action |
| `C-x p f` | Find a project file |
| `C-x p g` | Search project contents, using ripgrep when available |
| `C-x p d` | Browse the project in Dired |
| `C-x p c` | Run a build or test command from the project root |
| `C-x p s` | Open a project shell |
| `C-x p a` | Run the installed Codex CLI in a project terminal |
| `C-x g` | Open Magit status |
| `C-x C-f` | Open Helm's file picker |

In Dired, `C-s` searches filenames, `(` toggles file details, and `RET` opens the selected file. On macOS, Option acts as Meta and Command acts as Super.

Run project tests with `C-x p c` and enter the project's command, such as `go test ./...`, `cargo test`, or `pytest`. In the compilation buffer, `M-g n` and `M-g p` jump between recognized errors.

## Language tools

Eglot starts for supported file types when a language server is available on your `PATH`. Run `M-x eglot` to start it manually, including with a project-specific server.

| Language | Language server | Formatting |
| --- | --- | --- |
| Go | `gopls` | `goimports`, falling back to `gofmt` |
| Python | `pylsp`, `basedpyright-langserver`, or `pyright-langserver` | Black |
| Rust | `rust-analyzer` | `rustfmt` |
| C and C++ | `clangd` or `ccls` | `C-c l f` with a connected server |
| JavaScript and TypeScript | `typescript-language-server` | `C-c l f` with a connected server |

Run `M-x treesit-auto-install-all` to install grammars for the configured languages. Python, Go, Rust, C, C++, and JavaScript also have classic editing modes. Dedicated TypeScript and TSX modes need their grammars. See [Tree-sitter setup](https://github.com/renzmann/treesit-auto#configuration).

With Eglot connected, use `M-.` for definitions, `M-?` for references, `C-c l a` for code actions, `C-c l r` to rename, and `C-c l d` for diagnostics. [Eglot manual](https://joaotavora.github.io/eglot/)

For debugging, set a breakpoint with `M-x dape-breakpoint-toggle`, then run `M-x dape` and select an adapter. Use `lldb-dap` for C, C++, or Rust binaries built with debug information, `dlv` for Go, or `debugpy` for Python. On macOS, OrgMacs can locate Apple's `lldb-dap` from the command-line tools. See [Dape adapter setup](https://github.com/svaante/dape#supported-debug-adapters).

## Configuration

The Org files are the source of the configuration. Press `C-c e` to open `init.org`, edit it or a module under `config/`, then run `./setup.sh` and restart Emacs. The script tangles the Org files into the Lisp files used at startup.

| Module | Purpose |
| --- | --- |
| [core.org](config/core.org) | Packages, startup settings, and macOS modifiers |
| [ui.org](config/ui.org) | Theme, typography, dashboard, and modeline |
| [editing.org](config/editing.org) | Completion, Helm, and snippets |
| [programming.org](config/programming.org) | Projects, language servers, syntax, debugging, and Git |
| [languages.org](config/languages.org) | Language modes and formatters |
| [infrastructure.org](config/infrastructure.org) | Data formats, containers, and infrastructure |
| [org-mode.org](config/org-mode.org) | Org editing |
| [files.org](config/files.org) | Dired and file browsing |

Contributions are welcome. See the [contribution guide](CONTRIBUTING.md).

## License

OrgMacs is licensed under the [GNU General Public License v3](LICENSE).
