<div align="center">

# dotfiles

Modular dotfiles configuration with an interactive setup script, **GNU Stow** symlinks, **`lazy.nvim`**, native **LSP**, and **Starship**.

**English** · [Türkçe](docs/README.tr.md)

[![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![Ghostty 1.2.3+](https://img.shields.io/badge/Ghostty-1.2.3%2B-B14242?style=flat-square)](https://ghostty.org/)
[![Foot 1.25+](https://img.shields.io/badge/Foot-1.25%2B-5E81AC?style=flat-square)](https://codeberg.org/dnkl/foot)
[![Zsh + Starship](https://img.shields.io/badge/Zsh-Starship-38BDF8?style=flat-square&logo=zsh&logoColor=white)](https://www.zsh.org/)
[![Tmux 3.2+](https://img.shields.io/badge/Tmux-3.2%2B-1BB91F?style=flat-square&logo=tmux&logoColor=white)](https://github.com/tmux/tmux)
[![Lua Config](https://img.shields.io/badge/Lua-Config-2C2D72?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org/)
[![GNU Stow](https://img.shields.io/badge/GNU_Stow-Symlinks-4C566A?style=flat-square&logo=gnu&logoColor=white)](https://www.gnu.org/software/stow/)

</div>

---

## Highlights
- **Interactive TUI Installer (`install.sh`)** — truecolor dashboard (`gum` menus & spinners with a pure-Bash fallback) supporting **Arch/EndeavourOS (`pacman`/`yay`)** and **Ubuntu/Debian (`apt`)**.
- **Pure `lazy.nvim` setup** — no heavy distro wrapper, every plugin lives cleanly in its own file under `lua/plugins/`.
- **Terminal setups** — GPU-accelerated **Ghostty** and lightweight Wayland-native **Foot** (`1.25.0+` syntax).
- **Lean Zsh + Starship** — framework-free `.zshrc` with daily cached `compinit`, cross-distro `aliases.zsh` (`eza`, `bat`/`batcat`, `fd`/`fdfind`, `zoxide`), plugin support, and a **Starship** prompt (`~/.zshrc.local` kept untracked for machine-local overrides).
- **Tmux + TPM** — RGB truecolor & Neovim undercurl support, Vim-style pane splits/navigation, status bar, and `tmux-resurrect` / `tmux-continuum` persistence (plugins stored outside `~/.dotfiles` in `~/.tmux/plugins/`).
- **Stow-ready structure** — `$HOME`-mirrored packages (`nvim`, `ghostty`, `foot`, `zsh`, `tmux`) with automatic conflict backups via `./install.sh`.

## Structure

```text
.dotfiles/
├── .gitignore
├── install.sh                       # Interactive TUI installer & Stow manager
├── README.md                        # English guide
├── docs/
│   └── README.tr.md                 # Turkish guide
├── foot/
│   └── .config/
│       └── foot/
│           └── foot.ini             # Foot Wayland terminal config
├── ghostty/
│   └── .config/
│       └── ghostty/
│           └── config.ghostty       # Ghostty config
├── nvim/
│   └── .config/
│       └── nvim/
│           ├── init.lua             # Entry point
│           ├── lazy-lock.json       # Pinned plugin versions
│           └── lua/
│               ├── config/          # Core options, keymaps, autocmds, lazy bootstrap
│               └── plugins/         # Modular plugin specs (auto-loaded)
├── tmux/
│   └── .config/
│       └── tmux/
│           └── tmux.conf            # Tmux config + TPM plugin list
└── zsh/
    ├── .zshrc                       # Core Zsh config
    └── .config/
        └── zsh/
            ├── aliases.zsh          # Modern CLI & Git shortcuts
            └── starship.toml        # Starship prompt
```

## Requirements

- **Neovim** `0.11.x` *(tested on `0.11.6`; `0.12+` compatible)*
- **Ghostty** `>= 1.2.3` *(optional, if using the `ghostty` package; tested on `1.3.0-dev`)*
- **Foot** `>= 1.25.0` *(optional, Wayland Terminal if using `foot` package)*
- **Zsh & [Starship](https://starship.rs/)** *(optional, if using `zsh`)*
- **Tmux** `>= 3.2` *(optional, if using `tmux`; TPM is cloned automatically by `install.sh`)*
- **GNU Stow**, **Git** `>= 2.19`, **C compiler** (`gcc` or `clang`), `ripgrep`, `nodejs` & `npm` *(optional, for `ts_ls`)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(installed automatically by install.sh via ttf-hack-nerd on Arch/EndeavourOS or GitHub release on Ubuntu/Debian)*

```bash
# EndeavourOS / Arch Linux quick base deps (or let ./install.sh install everything)
sudo pacman -S --needed git stow base-devel ripgrep ttf-hack-nerd

# Ubuntu / Debian quick base deps
sudo apt update && sudo apt install -y git stow build-essential ripgrep curl unzip
```

## Installation

### Option A — Automated Interactive Installer (recommended)

   ```bash
   git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   ./install.sh
   ```

Use the menu to install **Core Essentials**, pick individual packages (`nvim`, `ghostty`, `foot`, `zsh`, `tmux`) with their own **Installation / Stow Setup** 
**/ Optional Packages / Optional Settings**, or run **Install & Setup All**.

### Option B — Manual Stow / Symlinks

1. **Clone and back up existing configs:**
    ```bash
    git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles

    mv ~/.zshrc ~/.zshrc.bak 2>/dev/null || true
    for dir in nvim ghostty foot zsh tmux; do
    mv "$HOME/.config/$dir" "$HOME/.config/${dir}.bak" 2>/dev/null || true
    done
    ```

2. **Symlink `~/.dotfiles` into `~/` and  `~/.config`:**
    ```bash
    
    mkdir -p ~/.config
    
    # Using GNU Stow (recommended)
    cd ~/.dotfiles && stow nvim ghostty foot zsh tmux
    
    # Or manual symlinks
    ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
    for dir in nvim ghostty foot zsh tmux; do
    ln -s ~/.dotfiles/$dir/.config/$dir ~/.config/$dir
    done
    ```

3. **Verify & launch:**
   ```bash
    foot --check-config       # Optional: validate Foot
    ghostty +validate-config  # Optional: validate Ghostty
    nvim                      # Bootstraps lazy.nvim plugins
    ```

> [!NOTE]
> On first launch, lazy.nvim bootstraps itself and installs all Neovim plugins automatically (:Lazy restore matches lazy-lock.json). For Tmux, press Ctrl+b then Shift+i to install TPM plugins, and Ctrl+b then Ctrl+s once to create your first tmux-resurrect snapshot.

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
| **Installer** | `install.sh` (Arch/EndeavourOS `pacman`/`yay` & Ubuntu/Debian `apt`, `gum` TUI, Stow helper) |
| **Shell & Prompt** | `Zsh` + `Starship` (`starship.toml`, `aliases.zsh`, `eza`, `bat`, `zoxide`) |
| **Multiplexer** | `Tmux` + `TPM` (`tmux.conf`, `tmux-sensible`, `tmux-resurrect`, `tmux-continuum`) |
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
<summary><strong>Keybindings Reference</strong> (Neovim Leader: <code>&lt;Space&gt;</code>·Tmux Prefix: <code>&lt;Ctrl+b&gt;</code>)</summary>

| Category | Key | Action |
| :--- | :--- | :--- |
| **Files** | `<leader>pv` | Open Netrw explorer (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` / `<leader>vh` | Find files / Git files / Grep string / Help tags |
| **Harpoon 2** | `<leader>a` / `<C-e>` | Add file / Toggle quick menu |
| | `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Jump to marked files `1`–`4` |
| **Git** | `<leader>gs` | Open Fugitive (`:Git`) |
| **Undo** | `<leader>u` | Toggle Undotree |
| **LSP** | `gd` / `K` / `<leader>vrr` / `<leader>vws` | Definition / Hover / References / Workspace symbols |
| | `<leader>vca` / `<leader>vrn` / `<leader>f` | Code action / Rename / Format buffer |
| | `<leader>vd` / `<leader>zig` / `<C-h>` *(Insert)* | Diagnostics float / Restart LSP / Signature help |
| **Editing** | `J` / `K` *(Visual)* | Move selected lines down / up |
| | `<C-d>` / `<C-u>` / `n` / `N` | Centered scrolling and search jumps |
| | `<leader>p` / `<leader>y` / `<leader>d` | Void paste / System clipboard yank / Void delete |
| **Utils** | `<leader>s` / `<leader>x` / `<leader>ee` | Replace word under cursor / `chmod +x` / Go error check |
| **Config** | `<leader>l` / `<leader>vpp` / `<leader><leader>` | Lazy UI / Plugins directory / Source current file |
| **Tmux (`Prefix = Ctrl+b`)** | `Prefix + \|` / `Prefix + -`  | Split vertically / horizontally (keeps path) |
| | `Prefix + h/j/k/l`·`H/J/K/L` | Select pane / Resize pane |
| | `Prefix + z` / `Prefix + c` | Zoom pane / New window (keeps path) |
| | `Prefix + [` (`v` / `y`)  | Vi copy-mode (select / yank) |
| | `Prefix + r` / `Prefix + I`  | Reload `tmux.conf` / Install TPM plugins |
| | `Prefix + Ctrl+s` / `Ctrl+r`  | Save / Restore `tmux-resurrect` session |
| **Theme** | `:lua ColorMyPencils("carbonfox")` | Preview alternate theme (`ashen` default, transparent background) |

</details>

---

## Compatibility Notes

- **Neovim `0.11.x` vs `0.12+`:** `lua/plugins/treesitter.lua` uses `branch = "master"` for Neovim `0.11` compatibility (`0.12+` users can switch to `branch = "main"`). Undotree automatically uses Neovim `0.12`'s built-in `:Undotree` when available and falls back to `mbbill/undotree` on `0.11`.
- **Expanding dotfiles:** Add new `$HOME`-mirrored folders (e.g. `tmux/.config/tmux/tmux.conf`, `zsh/.zshrc`) and run `stow tmux zsh`.
