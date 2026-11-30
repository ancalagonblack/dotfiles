# Dotfiles

[English](../README.md) | **Türkçe**

Lua, **`lazy.nvim`**, Neovim'in yerleşik **LSP (`vim.lsp.config`)** desteği, **`blink.cmp`** ve **`nvim-treesitter`** ile sıfırdan hazırlanmış modüler **Neovim** yapılandırması.

## Klasör Yapısı

```text
.dotfiles/
└── nvim/
    └── .config/
        └── nvim/
            ├── init.lua
            ├── lazy-lock.json
            └── lua/
                ├── config/      # temel ayarlar, kısayollar, autocmd'ler, lazy kurulumu
                └── plugins/     # modüler eklenti dosyaları (lazy.nvim otomatik yükler)
```

## Gereksinimler

- **Neovim** `0.11.x` *(`0.11.6` üzerinde test edildi; `0.12+` ile de çalışır — aşağıdaki `treesitter.lua` notuna bakın)*
- **Git** `>= 2.19`
- **C derleyicisi** (`gcc` veya `clang`) — Treesitter ayrıştırıcılarını derlemek için
- **`ripgrep`** — Telescope içinde metin araması (`<leader>ps`) için
- **`nodejs` ve `npm`** *(isteğe bağlı; Mason ile `ts_ls` kuracaksanız gereklidir)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(isteğe bağlı; ikonların düzgün görünmesi için)*

> **Ubuntu / Debian için hızlı bağımlılık kurulumu:**
> ```bash
> sudo apt update && sudo apt install -y git gcc ripgrep nodejs npm
> ```

## Kurulum

1. Depoyu bilgisayarınıza klonlayın:
   ```bash
   git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles
   ```

2. Varsa mevcut Neovim yapılandırmanızı yedekleyin:
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
   ```
   *(Eğer daha önce `packer.nvim` kullandıysanız, çakışmaları önlemek için eski Packer eklenti önbelleğini temizleyin: `rm -rf ~/.local/share/nvim/site/pack/packer ~/.cache/nvim`)*

3. Ayarları `~/.config/nvim` konumuna bağlayın (**iki yöntemden birini** seçin):
   ```bash
   mkdir -p ~/.config

   # Seçenek A: GNU Stow ile (önerilen)
   cd ~/.dotfiles && stow nvim

   # Seçenek B: Manuel sembolik bağlantı (ek araç gerektirmez)
   ln -s ~/.dotfiles/nvim/.config/nvim ~/.config/nvim
   ```

4. Neovim'i başlatın:
   ```bash
   nvim
   ```
   İlk açılışta `lazy.nvim` kendini otomatik olarak kuracak ve tüm eklentileri indirecektir. `lazy-lock.json` içindeki test edilmiş tam eklenti sürümlerini yüklemek için Neovim içinde `:Lazy restore` çalıştırabilirsiniz.

## Mevcut Ayarlarınızı Bozmadan Deneyin

Kendi Neovim kurulumunuza dokunmadan bu yapılandırmayı izole şekilde test etmek için `NVIM_APPNAME` kullanabilirsiniz:

```bash
git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles-test
mkdir -p ~/.config
ln -s ~/.dotfiles-test/nvim/.config/nvim ~/.config/nvim-test
NVIM_APPNAME=nvim-test nvim
```

*(Windows kullanıcıları `nvim/.config/nvim` klasörünün içeriğini `%LOCALAPPDATA%\nvim` yoluna kopyalayabilir veya sembolik bağlantı oluşturabilir.)*

## Öne Çıkan Özellikler ve Kısayollar (`<Space>` Leader Tuşu)

| Kategori | Kısayol | Açıklama |
| :--- | :--- | :--- |
| **Dosyalar** | `<leader>pv` | Netrw dosya gezginini açar (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` | Dosya bul / Git dosyaları / Metin ara (Grep) |
| **Harpoon 2** | `<leader>a` / `<C-e>` / `<C-h/j/k/l>` | Dosyayı işaretle / Menüyü aç-kapat / 1–4 arası dosyaya git |
| **Git** | `<leader>gs` | Fugitive'i açar (`:Git`) |
| **Undotree** | `<leader>u` | Geri alma ağacını (Undotree) aç/kapat |
| **LSP** | `gd` / `K` / `<leader>vca` / `<leader>vrn` / `<leader>f` | Tanıma git / Belgeyi gör / Kod aksiyonu / Yeniden adlandır / Formatla |
| **LSP** | `<leader>vrr` / `<leader>vd` / `<leader>zig` | Referansları bul / Hata penceresi / LSP'yi yeniden başlat |
| **Lazy** | `<leader>l` | Lazy eklenti yöneticisini aç |
| **Tema** | `:lua ColorMyPencils("rose-pine")` | Tema değiştir (varsayılan: saydam arka planlı `oxocarbon`) |

## Notlar

- **Neovim `0.11.x` ve `0.12+` uyumluluğu:** `lua/plugins/treesitter.lua` dosyası Neovim `0.11` ile tam uyum için `branch = "master"` kullanır. `lua/plugins/editor.lua` ve `keymaps.lua` dosyaları ise Neovim `0.12+` algıladığında yerleşik `:Undotree` aracını, `0.11` üzerinde otomatik olarak `mbbill/undotree` eklentisini kullanır.
- **Yeni dotfiles eklemek:** İleride başka araçlar eklemek isterseniz `$HOME` yapısını yansıtan yeni klasörler oluşturup (ör. `.dotfiles/tmux/.tmux.conf`, `.dotfiles/zsh/.zshrc`) `stow tmux zsh` komutuyla bağlayabilirsiniz.
