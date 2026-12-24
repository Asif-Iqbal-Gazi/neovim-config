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

```
init.lua
lua/
├── launch.lua                  -- Collects the plugin specs
├── configs/
│   ├── options.lua             -- Core Neovim options
│   ├── keymaps.lua             -- Global key mappings
│   ├── autocmds.lua            -- Auto commands
│   ├── colorscheme.lua         -- Built-in Catppuccin, transparent
│   ├── lsp.lua                 -- LSP and diagnostics
│   ├── lazy.lua                -- lazy.nvim setup
│   └── icons.lua               -- Icon definitions
└── plugins/
    ├── autopairs.lua           -- Auto-close brackets and quotes
    ├── blink-cmp.lua           -- Completion
    ├── colorizer.lua           -- Color preview in code
    ├── conform.lua             -- Formatting
    ├── dropbar.lua             -- Breadcrumbs in the winbar
    ├── fzf.lua                 -- Fuzzy finding
    ├── hardtime.lua            -- Vim habit trainer
    ├── indentline.lua          -- Indentation guides
    ├── lazydev.lua             -- Lua development support
    ├── lualine.lua             -- Statusline
    ├── mason.lua               -- Server and tool installer, nvim-lspconfig
    ├── oil.lua                 -- File explorer
    ├── penline.lua             -- ASCII/Unicode diagram drawing (Space t v)
    ├── showkeys.lua            -- Key press display
    ├── treesitter.lua          -- Parsing and highlighting
    └── whichkey.lua            -- Keymap discovery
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
