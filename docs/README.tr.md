<div align="center">

# dotfiles

**Lua**, **`lazy.nvim`**, yerleşik **LSP**, **`blink.cmp`** ve **`nvim-treesitter`** ile sıfırdan hazırlanmış modüler **Neovim** ve **Ghostty** yapılandırması.

[English](../README.md) · **Türkçe**

[![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![Ghostty 1.2.3+](https://img.shields.io/badge/Ghostty-1.2.3%2B-B14242?style=flat-square)](https://ghostty.org/)
[![Foot 1.25+](https://img.shields.io/badge/Foot-1.25%2B-5E81AC?style=flat-square)](https://codeberg.org/dnkl/foot)
[![Lua Config](https://img.shields.io/badge/Lua-Config-2C2D72?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org/)
[![lazy.nvim](https://img.shields.io/badge/lazy.nvim-Plugin_Manager-1E66F5?style=flat-square)](https://github.com/folke/lazy.nvim)
[![GNU Stow](https://img.shields.io/badge/GNU_Stow-Symlinks-4C566A?style=flat-square&logo=gnu&logoColor=white)](https://www.gnu.org/software/stow/)

</div>

---

## Öne Çıkan Özellikler

- **Saf `lazy.nvim` kurulumu** — hazır bir Neovim dağıtımı (distro) kullanmadan, tüm eklentiler `lua/plugins/` altında ayrı ve okunaklı dosyalarda tutulur.
- **Yerleşik Neovim LSP** — `vim.lsp.config` / `vim.lsp.enable`, `mason.nvim` ve `blink.cmp` ile modern LSP ve otomatik tamamlama.
- **Esnek tema geçişi** — saydam arka plan destekli `ColorMyPencils()` fonksiyonu ile hazır temalar arasında anında geçiş.
- **Hızlı açılış** — araçlar (`Telescope`, `Harpoon 2`, `Fugitive`) ve alternatif temalar ihtiyaç duyulana kadar yüklenmez (`0ms` açılış maliyeti).
- **Stow uyumlu yapı** — ileride `zsh`, `tmux` gibi diğer yapılandırmaları kolayca eklemek için `$HOME` yapısını yansıtan klasör düzeni.

## Dizin Yapısı

```text
.dotfiles/
├── docs/
│   └── README.tr.md             # Türkçe kılavuz
├── foot/
│   └── .config/
│       └── foot/
│           └── foot.ini         # Foot Wayland terminal yapılandırması
├── ghostty/
│   └── .config/
│       └── ghostty/
│           └── config.ghostty   # Ghostty yapılandırması
└── nvim/
    └── .config/
        └── nvim/
            ├── init.lua         # Giriş noktası
            ├── lazy-lock.json   # Sabitlenmiş eklenti sürümleri
            └── lua/
                ├── config/      # Temel ayarlar, kısayollar, autocmd ve lazy başlatıcı
                └── plugins/     # Modüler eklenti dosyaları (otomatik yüklenir)
```

## Gereksinimler

- **Neovim** `0.11.x` *(`0.11.6` üzerinde test edildi; `0.12+` ile de uyumludur)*
- **Ghostty** `>= 1.2.3` *(isteğe bağlı, sadece `ghostty` paketini kullanacaksanız; `1.3.0-dev` üzerinde test edildi)*
- **Foot** `>= 1.25.0` *(isteğe bağlı, `foot` paketi kullanılıyorsa.)*
- **Git** `>= 2.19`
- **C derleyicisi** (`gcc` veya `clang`) — Treesitter ayrıştırıcılarını derlemek için
- **`ripgrep`** — Telescope metin araması (`<leader>ps`) için
- **`nodejs` ve `npm`** *(isteğe bağlı; Mason üzerinden `ts_ls` kuracaksanız gereklidir)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(isteğe bağlı; Ghostty içinde JetBrains Mono + Nerd Font ikonları gömülü gelir)*

```bash
# Ubuntu / Debian için hızlı kurulum
sudo apt update && sudo apt install -y git gcc ripgrep nodejs npm
```

## Kurulum

1. **Depoyu klonlayın:**
   ```bash
   git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles
   ```

2. **Varsa mevcut yapılandırmalarınızı yedekleyin:**
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
   mv ~/.config/ghostty ~/.config/ghostty.bak 2>/dev/null || true
   mv ~/.config/foot ~/.config/foot.bak 2>/dev/null || true
   ```
   *(Daha önce `packer.nvim` kullandıysanız çakışmaları önlemek için `rm -rf ~/.local/share/nvim/site/pack/packer ~/.cache/nvim` komutunu çalıştırın.)*

3. **`~/.dotfiles` klasörünü `~/.config` altına bağlayın:**
   ```bash
   mkdir -p ~/.config

   # Seçenek A: GNU Stow ile (önerilen)
   cd ~/.dotfiles && stow nvim ghostty foot

   # Seçenek B: Manuel sembolik bağlantılar
   ln -s ~/.dotfiles/nvim/.config/nvim ~/.config/nvim
   ln -s ~/.dotfiles/ghostty/.config/ghostty ~/.config/ghostty
   ln -s ~/.dotfiles/foot/.config/foot ~/.config/foot
   ```

4. **Neovim'i başlatın (Ghostty'de ayarları anında yenilemek için `Ctrl + Shift + ,`):**
```bash
   nvim
   ```

** İsteğe bağlı, Foot yapılandırmasını doğrular:**
```bash
  foot --check-config
```

> [!NOTE]
> İlk açılışta `lazy.nvim` kendini otomatik olarak kurar ve tüm eklentileri indirir. `lazy-lock.json` içindeki test edilmiş tam eklenti sürümlerine geçmek için Neovim içinde `:Lazy restore` çalıştırabilirsiniz.

> [!TIP]
> **Kendi Neovim ayarlarınızı bozmadan denemek ister misiniz?**
> ```bash
> git clone https://github.com/ancalagonblack/dotfiles.git ~/.dotfiles-test
> mkdir -p ~/.config
> ln -s ~/.dotfiles-test/nvim/.config/nvim ~/.config/nvim-test
> NVIM_APPNAME=nvim-test nvim
> ```
> *(Windows kullanıcıları `nvim/.config/nvim` içeriğini `%LOCALAPPDATA%\nvim` konumuna kopyalayabilir veya bağlayabilir.)*

---

## Eklenti Yığını ve Kısayollar

<details>
<summary><strong>Dahil Edilen Eklentiler ve Araçlar</strong></summary>

| Görev | Eklenti / Özellik |
| :--- | :--- |
| **Terminal (Ghostty)** | `Ghostty` (`config.ghostty`, GPU hızlandırılmalı terminal|
| **Terminal (Foot)** | `Foot` (`foot.ini`, hafif Wayland Terminali|
| **Eklenti Yöneticisi** | `folke/lazy.nvim` (taşınabilirlik için `rocks` devre dışı) |
| **LSP ve Araçlar** | Yerleşik `vim.lsp` + `neovim/nvim-lspconfig` + `mason-org/mason.nvim` + `mason-lspconfig.nvim` |
| **Otomatik Tamamlama** | `saghen/blink.cmp` + `rafamadriz/friendly-snippets` |
| **Sözdizimi (AST)** | `nvim-treesitter/nvim-treesitter` (Neovim `0.11` için `master` dalı) |
| **Gezinme ve Arama** | `nvim-telescope/telescope.nvim` · `ThePrimeagen/harpoon` (`harpoon2`) |
| **Git ve Geri Alma** | `tpope/vim-fugitive` · Yerleşik `:Undotree` (`0.12+`) / `mbbill/undotree` (`0.11`) |
| **Temalar** | `ashen` (varsayılan), `mfd-scarlet`, `carbonfox` / `nightfox`, `iceberg`, `oxocarbon`, `rose-pine`, `gruvbox`, `melange`, `neg`, `cyberpunk` |

</details>

<details>
<summary><strong>Tüm Kısayollar</strong> (<code>&lt;Space&gt;</code> Leader Tuşu)</summary>

| Kategori | Kısayol | Açıklama |
| :--- | :--- | :--- |
| **Dosyalar** | `<leader>pv` | Netrw dosya gezginini aç (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` / `<leader>vh` | Dosya bul / Git dosyaları / Metin ara / Yardım etiketleri |
| **Harpoon 2** | `<leader>a` / `<C-e>` | Dosya işaretle / Hızlı menüyü aç-kapat |
| **Harpoon 2** | `<C-h>` `<C-j>` `<C-k>` `<C-l>` | İşaretli `1`–`4` arası dosyalara geç |
| **Git** | `<leader>gs` | Fugitive'i aç (`:Git`) |
| **Geri Alma** | `<leader>u` | Undotree penceresini aç/kapat |
| **LSP** | `gd` / `K` / `<leader>vrr` / `<leader>vws` | Tanıma git / Belgeyi gör / Referanslar / Çalışma alanı sembolleri |
| **LSP** | `<leader>vca` / `<leader>vrn` / `<leader>f` | Kod aksiyonu / Yeniden adlandır / Dosyayı formatla |
| **LSP** | `<leader>vd` / `<leader>zig` / `<C-h>` *(Insert)* | Hata penceresi / LSP'yi yeniden başlat / İmza yardımı |
| **Düzenleme** | `J` / `K` *(Visual)* | Seçili satırları aşağı / yukarı taşı |
| **Düzenleme** | `<C-d>` / `<C-u>` / `n` / `N` | İmleci ortalayarak kaydırma ve arama geçişi |
| **Düzenleme** | `<leader>p` / `<leader>y` / `<leader>d` | Register'ı bozmadan yapıştır / Sistem panosuna kopyala / Boşa sil |
| **Araçlar** | `<leader>s` / `<leader>x` / `<leader>ee` | İmleç altındaki kelimeyi değiştir / `chmod +x` / Go hata bloğu |
| **Yapılandırma** | `<leader>l` / `<leader>vpp` / `<leader><leader>` | Lazy arayüzü / Eklentiler klasörü / Mevcut dosyayı yeniden yükle (`source`) |
| **Tema** | `:lua ColorMyPencils("carbonfox")` | Saydam arka planlı tema önizle (`ashen` varsayılan) |

</details>

---

## Uyumluluk Notları

- **Neovim `0.11.x` ve `0.12+`:** `lua/plugins/treesitter.lua` dosyası Neovim `0.11` uyumluluğu için `branch = "master"` kullanır (`0.12+` kullanıcıları isterse `branch = "main"` yapısına geçebilir). Undotree ise Neovim `0.12` varsa yerleşik `:Undotree` aracını, `0.11` üzerinde otomatik olarak `mbbill/undotree` eklentisini kullanır.
- **Yeni araç ekleme:** `$HOME` dizinini yansıtan yeni klasörler ekleyip (ör. `tmux/.config/tmux/tmux.conf`, `zsh/.zshrc`) `stow tmux zsh` komutuyla bağlayabilirsiniz.
