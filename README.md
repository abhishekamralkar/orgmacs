# OrgMacs

OrgMacs is a literate Emacs configuration for coding, project navigation, and Org Mode. It combines Eglot, native Tree-sitter modes, Company, Helm, Magit, and Dired in an Ef Owl desktop theme.

## Install

Use GNU Emacs 30.2 or newer and Git. The CI workflow checks startup on Emacs 30.2 and 31.1. For native syntax highlighting, use a build with Tree-sitter support and install a C/C++ compiler to build grammars.

Clone into a separate profile directory so you can try it alongside an existing Emacs setup.

```sh
git clone https://github.com/abhishekamralkar/orgmacs.git
cd orgmacs
./setup.sh
emacs --init-directory="$PWD"
```

The first launch installs Lisp packages from the configured package archives. Set `ORGMACS_EMACS` when running `setup.sh` if your Emacs executable is outside your shell's PATH.

The graphical editor uses Monaspace Neon for code and Monaspace Radon for comments when installed. Avenir Next is preferred for interface text, and a Nerd Font supplies file and status icons. Every font is optional.

## Work in a project

| Shortcut | Action |
| --- | --- |
| `C-x p p` | Switch projects and choose a project action |
| `C-x p f` | Find a project file |
| `C-x p g` | Search project contents, using ripgrep when available |
| `C-x p d` | Browse the project in Dired |
| `C-x p c` | Run a build or test command from the project root |
| `C-x p s` | Open a project shell |
| `C-x g` | Open Magit status |
| `C-x C-f` | Open Helm's file picker |
| `C-x p a` | Run the installed Codex CLI in a project terminal |

In Dired, `C-s` searches filenames, `(` toggles file details, and `RET` opens the selected item. In graphical macOS Emacs, Option is Meta and Command is Super.

For tests, run `C-x p c` and enter your project's command, such as `go test ./...`, `cargo test`, or `pytest`. The compilation buffer lets you jump to recognized errors with `M-g n` and `M-g p`.

## Language tools

Eglot starts for supported local files when the corresponding server is on PATH. Use `M-x eglot` to start it explicitly, including with a server configured for your project.

| Language | Language server | Format on save |
| --- | --- | --- |
| Go | `gopls` | `goimports`, with `gofmt` as the fallback |
| Python | `pylsp`, `basedpyright-langserver`, or `pyright-langserver` | Black |
| Rust | `rust-analyzer` | `rustfmt` |
| C and C++ | `clangd` or `ccls` | Use `C-c l f` with a connected server |
| JavaScript and TypeScript | `typescript-language-server` | Use `C-c l f` with a connected server |

Run `M-x treesit-auto-install-all` to install grammars for the configured languages. Python, Go, Rust, C, C++, and JavaScript can use their classic editing modes without grammars. Install the TypeScript and TSX grammars to enable their dedicated modes. [Tree-sitter setup](https://github.com/renzmann/treesit-auto#configuration)

With a language server connected, use `M-.` for definitions, `M-?` for references, `C-c l a` for code actions, `C-c l r` to rename, and `C-c l d` to list diagnostics. Company reads completions from Emacs, and Flymake displays diagnostics in buffers managed by Eglot. [Eglot manual](https://joaotavora.github.io/eglot/)

For debugging, set a breakpoint with `M-x dape-breakpoint-toggle`, then run `M-x dape` and choose your adapter. Use `lldb-dap` with a C, C++, or Rust binary built with debug information, `dlv` for Go, or `debugpy` for Python. OrgMacs can locate the Apple command-line tools' `lldb-dap` on macOS. [Dape adapter setup](https://github.com/svaante/dape#supported-debug-adapters)

## Edit the configuration

Use `C-c e` to open `init.org`. Edit it or the matching module in `config/`, then rerun `./setup.sh` and restart Emacs. The Org files are the source. The generated Lisp files and local state stay outside version control.

| Module | Purpose |
| --- | --- |
| `core.org` | Packages, startup settings, and macOS modifiers |
| `ui.org` | Theme, typography, dashboard, and modeline |
| `editing.org` | Completion, Helm, and snippets |
| `programming.org` | Projects, language servers, syntax, debugging, and Git |
| `languages.org` | Language modes and formatters |
| `infrastructure.org` | Data formats, containers, and infrastructure |
| `org-mode.org` | Org editing |
| `files.org` | Dired and file browsing |

## License

OrgMacs is licensed under the [GNU General Public License v3](LICENSE).
