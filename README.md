# 🛠️ My Neovim Config

A modular and minimal Neovim configuration tailored for performance, modern UX, and power-user features — all built on top of Neovim **0.13+**.

> ✨ Designed for developers who want clarity, speed, and control.

---

## 📦 Requirements

Install these before the first launch.

| Requirement | Used for |
|---|---|
| Neovim **0.13 or newer** | the config uses 0.13 features and fails to start on 0.12 |
| `git`, `curl`, `tar`, `unzip`, `gzip` | downloading plugins, servers and tools |
| A C compiler | building treesitter parsers |
| Node.js (current LTS) and `npm` | HTML, JSON and TypeScript servers, `prettierd` |
| `ripgrep`, `fzf` | searching |
| A [Nerd Font](https://www.nerdfonts.com/), selected in your terminal | icons |
| `wl-clipboard` or `xclip` (Linux only) | system clipboard |

**macOS** (Homebrew):

```sh
xcode-select --install   # C compiler and git
brew install neovim ripgrep fzf node
brew install --cask font-jetbrains-mono-nerd-font
```

**Ubuntu**:

```sh
sudo apt install git curl tar unzip gzip build-essential ripgrep fzf wl-clipboard
```

Ubuntu's own Neovim and Node.js packages may be too old. Install Neovim from the
[official releases](https://github.com/neovim/neovim/releases) and a current
Node.js LTS from [nodejs.org](https://nodejs.org/).

### Optional languages

These need their own toolchain, so they are not installed automatically. Install
the requirement, then run the command inside Neovim. The server is enabled as
soon as it is installed.

| Language | Requirement | Command |
|---|---|---|
| Rust | [rustup](https://rustup.rs/) (provides `cargo`) | `:MasonInstall rust-analyzer` |
| Java | JDK 21 or newer, `python3` | `:MasonInstall jdtls` |
| Python type checking and completion | Node.js | `:MasonInstall pyright` |

---

## 🧾 File Structure Overview

```lua
init.lua
├── launch.lua                  -- Bootstraps plugin manager and essential setup
├── configs/
│   ├── options.lua             -- Core Neovim options
│   ├── keymaps.lua             -- Global key mappings
│   ├── autocmds.lua            -- Auto commands
│   ├── lsp.lua                 -- LSP and diagnostics configuration
│   ├── lazy.lua                -- Lazy.nvim plugin manager configuration
│   └── icons.lua               -- Icon definitions used across plugins
├── lsp/
│   ├── clangd.lua              -- C/C++
│   ├── html.lua                -- HTML
│   ├── jdtls.lua               -- Java
│   ├── jsonls.lua              -- JSON
│   ├── lua_ls.lua              -- Lua
│   ├── ruff.lua                -- Python
│   ├── rust_analyzer.lua       -- Rust
│   └── ts_ls.lua               -- TypeScript/JavaScript
└── plugins/
    ├── colorscheme.lua         -- Theme and colorscheme (Catppuccin)
    ├── lualine.lua             -- Statusline setup
    ├── treesitter.lua          -- Syntax highlighting and parsing
    ├── conform.lua             -- Code formatting
    ├── oil.lua                 -- File explorer (alternative to NvimTree)
    ├── mason.lua               -- LSP server installer
    ├── whichkey.lua            -- Keymap discovery
    ├── showkeys.lua            -- Key press feedback
    ├── blink-cmp.lua           -- Completion engine
    ├── fzf.lua                 -- Fuzzy finding via fzf-lua
    ├── autopairs.lua           -- Auto-close brackets/quotes
    ├── navic.lua               -- Breadcrumb nav for LSP
    ├── breadcrumbs.lua         -- Enhanced winbar breadcrumbs
    ├── comment.lua             -- Commenting support
    ├── indentline.lua          -- Indentation guides
    ├── colorizer.lua           -- Color preview in code
    ├── lazydev.lua             -- Lua development support
    ├── hardtime.lua            -- Vim muscle memory trainer
    ├── smear-cursor.lua        -- Cursor animation
    └── penline.lua             -- ASCII/Unicode diagram drawing (Space t v)
```

---

## 🚀 Getting Started

1. Clone this config into the Neovim config directory:
```sh
git clone https://github.com/Asif-Iqbal-Gazi/neovim-config.git ~/.config/nvim
```
2. Open Neovim. Plugins, language servers and parsers download on the first launch.
   Wait for them to finish, then restart. `:checkhealth` reports anything missing.
```sh
nvim
```
3. You're good to go! Explore your new setup, and start coding ✨

---

## 🎯 Goals of This Config
- **Fast startup** with Lazy loading 
- **Rich LSP support** out of the box 
- **Modern UI** using treesitter, colorizer, breadcrumbs 
- **Developer productivity** via keymaps, commenting, formatting, fuzzy finders 

---

## 🤝 Credits
Built with ❤️ using the Neovim ecosystem and these amazing open-source tools: 
- [lazy.nvim](https://github.com/folke/lazy.nvim) 
- [fzf-lua](https://github.com/ibhagwan/fzf-lua) 
- [mason.nvim](https://github.com/williamboman/mason.nvim) 
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) 

---

## 🐛 Issues / Feedback
Feel free to open a PR or issue on the repository if you have ideas, bug reports, or improvements! 

---
