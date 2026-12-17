<div align="center">

# dotfiles

Modular dotfiles configuration built with **Lua**, **`lazy.nvim`**, native **LSP**, **`blink.cmp`**, and **`nvim-treesitter`**.

**English** · [Türkçe](docs/README.tr.md)

[![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![Ghostty 1.2.3+](https://img.shields.io/badge/Ghostty-1.2.3%2B-B14242?style=flat-square)](https://ghostty.org/)
[![Foot 1.25+](https://img.shields.io/badge/Foot-1.25%2B-5E81AC?style=flat-square)](https://codeberg.org/dnkl/foot)
[![Lua Config](https://img.shields.io/badge/Lua-Config-2C2D72?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org/)
[![lazy.nvim](https://img.shields.io/badge/lazy.nvim-Plugin_Manager-1E66F5?style=flat-square)](https://github.com/folke/lazy.nvim)
[![GNU Stow](https://img.shields.io/badge/GNU_Stow-Symlinks-4C566A?style=flat-square&logo=gnu&logoColor=white)](https://www.gnu.org/software/stow/)

</div>

---

## Highlights

- **Pure `lazy.nvim` setup** — no heavy distro wrapper, every plugin lives cleanly in its own file under `lua/plugins/`.
- **Native Neovim LSP** — configured with `vim.lsp.config` / `vim.lsp.enable`, `mason.nvim`, and `blink.cmp`.
- **Flexible theme switching** — transparent background helper `ColorMyPencils()` with multiple ready-to-try palletes.
- **Fast startup** — lazy-loaded tools (`Telescope`, `Harpoon 2`, `Fugitive`) and lazy-loaded alternate colorschemes (`0ms` cost until activated).
- **Stow-ready structure** — clean `$HOME`-mirrored layout ready for extra tools (`zsh`, `tmux`, etc.).

## Structure

```text
.dotfiles/
├── docs/
│   └── README.tr.md             # Turkish guide
├── foot/
│   └── .config/
│       └── foot/
│           └── foot.ini         # Foot Wayland terminal config
├── ghostty/
│   └── .config/
│       └── ghostty/
│           └── config.ghostty   # Ghostty config
└── nvim/
    └── .config/
        └── nvim/
            ├── init.lua         # Entry point
            ├── lazy-lock.json   # Pinned plugin versions
            └── lua/
                ├── config/      # Core options, keymaps, autocmds, lazy bootstrap
                └── plugins/     # Modular plugin specs (auto-loaded)
```

## Requirements

- **Neovim** `0.11.x` *(tested on `0.11.6`; `0.12+` compatible)*
- **Ghostty** `>= 1.2.3` *(optional, if using the `ghostty` package; tested on `1.3.0-dev`)*
- **Foot** `>= 1.25.0` *(optional, Wayland Terminal if using `foot` package)*
- **Git** `>= 2.19`
- **C compiler** (`gcc` or `clang`) for Treesitter parsers
- **`ripgrep`** for Telescope grep (`<leader>ps`)
- **`nodejs` & `npm`** *(optional, required if installing `ts_ls` via Mason)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(optional; Ghostty embeds JetBrains Mono + Nerd Font symbols out of the box)*

```bash
# Ubuntu / Debian quick dependencies
sudo apt update && sudo apt install -y git gcc ripgrep nodejs npm
```

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles
   ```

2. **Back up any existing configs:**
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
   mv ~/.config/ghostty ~/.config/ghostty.bak 2>/dev/null || true
   mv ~/.config/foot ~/.config/foot.bak 2>/dev/null || true
   ```

3. **Symlink `~/.dotfiles` into `~/.config`:**
   ```bash
   mkdir -p ~/.config

   # Option A: Using GNU Stow (recommended)
   cd ~/.dotfiles && stow nvim ghostty foot

   # Option B: Manual symlinks
   ln -s ~/.dotfiles/nvim/.config/nvim ~/.config/nvim
   ln -s ~/.dotfiles/ghostty/.config/ghostty ~/.config/ghostty
   ln -s ~/.dotfiles/foot/.config/foot ~/.config/foot
   ```

4. **Launch Neovim (and reload Ghostty with `Ctrl + Shift + ,`):**
   ```bash
   nvim
   ```

   **Optionally, check Foot config:**
   ```bash
   foot --check-config
   ```

> [!NOTE]
> On first launch, `lazy.nvim` bootstraps itself and installs all plugins automatically. Run `:Lazy restore` inside Neovim if you want to match the exact pinned commits in `lazy-lock.json`.

> [!TIP]
> **Want to test Neovim without touching your own config?**
> ```bash
> git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles-test
> mkdir -p ~/.config
> ln -s ~/.dotfiles-test/nvim/.config/nvim ~/.config/nvim-test
> NVIM_APPNAME=nvim-test nvim
> ```
> *(Windows users can copy or symlink `nvim/.config/nvim` into `%LOCALAPPDATA%\nvim`.)*

---

## Stack & Keybindings

<details>
<summary><strong>Included Plugins & Core Stack</strong></summary>

| Role | Plugin / Feature |
| :--- | :--- |
| **Terminal (Ghostty)** | `Ghostty` (`config.ghostty`, GPU accelerated terminal) |
| **Terminal (Foot)** | `Foot` (`foot.ini`, lightweight Wayland terminal) |
| **Plugin Manager** | `folke/lazy.nvim` (`rocks` disabled for portability) |
| **LSP & Tooling** | Native `vim.lsp` + `neovim/nvim-lspconfig` + `mason-org/mason.nvim` + `mason-lspconfig.nvim` |
| **Completion** | `saghen/blink.cmp` + `rafamadriz/friendly-snippets` |
| **Syntax & AST** | `nvim-treesitter/nvim-treesitter` (`master` branch for Neovim `0.11`) |
| **Navigation** | `nvim-telescope/telescope.nvim` · `ThePrimeagen/harpoon` (`harpoon2`) |
| **Git & Undo** | `tpope/vim-fugitive` · Built-in `:Undotree` (`0.12+`) / `mbbill/undotree` (`0.11`) |
| **Themes** | `ashen` (default), `mfd-scarlet`, `carbonfox` / `nightfox`, `iceberg`, `oxocarbon`, `rose-pine`, `gruvbox`, `melange`, `neg`, `cyberpunk` |

</details>

<details>
<summary><strong>Keybindings Reference</strong> (<code>&lt;Space&gt;</code> as Leader)</summary>

| Category | Key | Action |
| :--- | :--- | :--- |
| **Files** | `<leader>pv` | Open Netrw explorer (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` / `<leader>vh` | Find files / Git files / Grep string / Help tags |
| **Harpoon 2** | `<leader>a` / `<C-e>` | Add file / Toggle quick menu |
| **Harpoon 2** | `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Jump to marked files `1`–`4` |
| **Git** | `<leader>gs` | Open Fugitive (`:Git`) |
| **Undo** | `<leader>u` | Toggle Undotree |
| **LSP** | `gd` / `K` / `<leader>vrr` / `<leader>vws` | Definition / Hover / References / Workspace symbols |
| **LSP** | `<leader>vca` / `<leader>vrn` / `<leader>f` | Code action / Rename / Format buffer |
| **LSP** | `<leader>vd` / `<leader>zig` / `<C-h>` *(Insert)* | Diagnostics float / Restart LSP / Signature help |
| **Editing** | `J` / `K` *(Visual)* | Move selected lines down / up |
| **Editing** | `<C-d>` / `<C-u>` / `n` / `N` | Centered scrolling and search jumps |
| **Editing** | `<leader>p` / `<leader>y` / `<leader>d` | Void paste / System clipboard yank / Void delete |
| **Utils** | `<leader>s` / `<leader>x` / `<leader>ee` | Replace word under cursor / `chmod +x` / Go error check |
| **Config** | `<leader>l` / `<leader>vpp` / `<leader><leader>` | Lazy UI / Plugins directory / Source current file |
| **Theme** | `:lua ColorMyPencils("carbonfox")` | Preview alternate theme (`ashen` default, transparent background) |

</details>

---

## Compatibility Notes

- **Neovim `0.11.x` vs `0.12+`:** `lua/plugins/treesitter.lua` uses `branch = "master"` for Neovim `0.11` compatibility (`0.12+` users can switch to `branch = "main"`). Undotree automatically uses Neovim `0.12`'s built-in `:Undotree` when available and falls back to `mbbill/undotree` on `0.11`.
- **Expanding dotfiles:** Add new `$HOME`-mirrored folders (e.g. `tmux/.config/tmux/tmux.conf`, `zsh/.zshrc`) and run `stow tmux zsh`.
