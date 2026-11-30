# Dotfiles
**English** | [Türkçe](docs/README.tr.md)

Personal dotfiles featuring a modular **Neovim** configuration built with **Lua**, **`lazy.nvim`**, native **LSP (`vim.lsp.config`)**, **`blink.cmp`**, and **`nvim-treesitter`**.

## Structure

```text
.dotfiles/
└── nvim/
    └── .config/
        └── nvim/
            ├── init.lua
            ├── lazy-lock.json
            └── lua/
                ├── config/      # options, keymaps, autocmds, lazy bootstrap
                └── plugins/     # modular plugin specs (auto-loaded by lazy.nvim)
```

## Requirements

- **Neovim** `0.11.x` *(tested on `0.11.6`; `0.12+` also works — see `treesitter.lua` note)*
- **Git** `>= 2.19`
- **C compiler** (`gcc` or `clang`) for compiling Treesitter parsers
- **`ripgrep`** for Telescope grep (`<leader>ps`)
- **`nodejs` & `npm`** *(optional, required if installing `ts_ls` via Mason)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(optional, for icons)*

> **Ubuntu / Debian quick dependencies:**
> ```bash
> sudo apt update && sudo apt install -y git gcc ripgrep nodejs npm
> ```

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles
   ```

2. Back up any existing Neovim config (and remove old Packer plugins if migrating):
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
   ```

3. Symlink the config into `~/.config/nvim` using **either** method:
   ```bash
   mkdir -p ~/.config

   # Option A: Using GNU Stow
   cd ~/.dotfiles && stow nvim

   # Option B: Manual symlink (no extra tools needed)
   ln -s ~/.dotfiles/nvim/.config/nvim ~/.config/nvim
   ```

4. Launch Neovim:
   ```bash
   nvim
   ```
   `lazy.nvim` will automatically bootstrap itself and install all plugins. To pin to the exact tested commits in `lazy-lock.json`, run `:Lazy restore`.

## Try Without Overwriting Your Existing Config

```bash
git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles-test
mkdir -p ~/.config
ln -s ~/.dotfiles-test/nvim/.config/nvim ~/.config/nvim-test
NVIM_APPNAME=nvim-test nvim
```

*(Windows users can copy or symlink `nvim/.config/nvim` to `%LOCALAPPDATA%\nvim`.)*

## Highlights & Keybindings (`<Space>` as Leader)

| Area | Keybinding | Action |
| :--- | :--- | :--- |
| **Files** | `<leader>pv` | Open Netrw explorer (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` | Find files / Git files / Grep prompt |
| **Harpoon 2** | `<leader>a` / `<C-e>` / `<C-h/j/k/l>` | Add file / Toggle menu / Jump 1–4 |
| **Git** | `<leader>gs` | Open Fugitive (`:Git`) |
| **Undotree** | `<leader>u` | Toggle Undotree |
| **LSP** | `gd` / `K` / `<leader>vca` / `<leader>vrn` / `<leader>f` | Definition / Hover / Code Action / Rename / Format |
| **LSP** | `<leader>vrr` / `<leader>vd` / `<leader>zig` | References / Diagnostics / Restart LSP |
| **Lazy** | `<leader>l` | Open Lazy plugin manager |
| **Colorscheme** | `:lua ColorMyPencils("rose-pine")` | Switch theme (`oxocarbon` default, transparent bg) |

## Notes

- **Neovim `0.11.x` vs `0.12+`:** `lua/plugins/treesitter.lua` uses `branch = "master"` for Neovim `0.11` compatibility. `lua/plugins/editor.lua` and `keymaps.lua` automatically use Neovim `0.12`'s built-in `:Undotree` when available and fall back to `mbbill/undotree` on `0.11`.
- **Adding more dotfiles later:** Add new top-level folders mirroring `$HOME` (e.g. `.dotfiles/tmux/.tmux.conf`, `.dotfiles/zsh/.zshrc`) and run `stow tmux zsh`.
