<div align="center">

# dotfiles

Etkileşimli kurulum betiği, **GNU Stow** sembolik bağlantıları, **`lazy.nvim`**, yerleşik **LSP** ve **Starship** ile hazırlanmış modüler dotfiles yapılandırması.

[English](../README.md) · **Türkçe**

[![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![Ghostty 1.2.3+](https://img.shields.io/badge/Ghostty-1.2.3%2B-B14242?style=flat-square)](https://ghostty.org/)
[![Foot 1.25+](https://img.shields.io/badge/Foot-1.25%2B-5E81AC?style=flat-square)](https://codeberg.org/dnkl/foot)
[![Zsh + Starship](https://img.shields.io/badge/Zsh-Starship-38BDF8?style=flat-square&logo=zsh&logoColor=white)](https://www.zsh.org/)
[![Tmux 3.2+](https://img.shields.io/badge/Tmux-3.2%2B-1BB91F?style=flat-square&logo=tmux&logoColor=white)](https://github.com/tmux/tmux)
[![Lua Config](https://img.shields.io/badge/Lua-Config-2C2D72?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org/)
[![GNU Stow](https://img.shields.io/badge/GNU_Stow-Symlinks-4C566A?style=flat-square&logo=gnu&logoColor=white)](https://www.gnu.org/software/stow/)

</div>

---

## Öne Çıkan Özellikler

- **Etkileşimli TUI Kurulum Betiği (`install.sh`)** — **Arch/EndeavourOS (`pacman`/`yay`)** ve **Ubuntu/Debian (`apt`)** destekli truecolor panel (`gum` menüleri ve yükleme göstergeleri, saf Bash yedeği ile).
- **Saf `lazy.nvim` kurulumu** — ağır bir dağıtım sarmalayıcısı (distro) kullanmadan, tüm eklentiler `lua/plugins/` altında ayrı ve düzenli dosyalarda tutulur.
- **Terminal yapılandırmaları** — GPU hızlandırmalı **Ghostty** ve hafif, Wayland uyumlu yerel **Foot** (`1.25.0+` sözdizimi).
- **Sade Zsh + Starship** — framework kullanmayan `.zshrc`, günlük önbellekli `compinit`, dağıtımlar arası uyumlu `aliases.zsh` (`eza`, `bat`/`batcat`, `fd`/`fdfind`, `zoxide`), eklenti desteği ve **Starship** komut istemi (`~/.zshrc.local` makineye özel ayarlar için Git takibi dışında tutulur).
- **Tmux + TPM** — RGB truecolor ve Neovim undercurl desteği, Vim tarzı bölme/gezinme kısayolları, durum çubuğu ve `tmux-resurrect` / `tmux-continuum` oturum kalıcılığı (eklentiler `~/.dotfiles` dışında, `~/.tmux/plugins/` içinde saklanır).
- **Stow uyumlu yapı** — `$HOME` yapısını yansıtan paketler (`nvim`, `ghostty`, `foot`, `zsh`, `tmux`) ve `./install.sh` üzerinden çakışmalara karşı otomatik yedekleme.

## Dizin Yapısı

```text
.dotfiles/
├── .gitignore
├── install.sh                       # Etkileşimli TUI kurulum betiği ve Stow yöneticisi
├── README.md                        # İngilizce kılavuz
├── docs/
│   └── README.tr.md                 # Türkçe kılavuz
├── foot/
│   └── .config/
│       └── foot/
│           └── foot.ini             # Foot Wayland terminal yapılandırması
├── ghostty/
│   └── .config/
│       └── ghostty/
│           └── config.ghostty       # Ghostty yapılandırması
├── nvim/
│   └── .config/
│       └── nvim/
│           ├── init.lua             # Giriş noktası
│           ├── lazy-lock.json       # Sabitlenmiş eklenti sürümleri
│           └── lua/
│               ├── config/          # Temel ayarlar, kısayollar, autocmd ve lazy başlatıcı
│               └── plugins/         # Modüler eklenti dosyaları (otomatik yüklenir)
├── tmux/
│   └── .config/
│       └── tmux/
│           └── tmux.conf            # Tmux yapılandırması + TPM eklenti listesi
└── zsh/
    ├── .zshrc                       # Temel Zsh yapılandırması
    └── .config/
        └── zsh/
            ├── aliases.zsh          # Modern CLI ve Git kısayolları
            └── starship.toml        # Starship komut istemi
```

## Gereksinimler

- **Neovim** `0.11.x` *(`0.11.6` üzerinde test edildi; `0.12+` ile de uyumludur)*
- **Ghostty** `>= 1.2.3` *(isteğe bağlı, sadece `ghostty` paketini kullanacaksanız; `1.3.0-dev` üzerinde test edildi)*
- **Foot** `>= 1.25.0` *(isteğe bağlı, `foot` paketi kullanılacaksa Wayland terminali)*
- **Zsh ve [Starship](https://starship.rs/)** *(isteğe bağlı, `zsh` kullanılacaksa)*
- **Tmux** `>= 3.2` *(isteğe bağlı, `tmux` kullanılacaksa; TPM `install.sh` tarafından otomatik olarak klonlanır)*
- **GNU Stow**, **Git** `>= 2.19`, **C derleyicisi** (`gcc` veya `clang`), `ripgrep`, `nodejs` ve `npm` *(isteğe bağlı; `ts_ls` için)*
- **[Nerd Font](https://www.nerdfonts.com/)** *(Arch/EndeavourOS üzerinde `ttf-hack-nerd`, Ubuntu/Debian üzerinde GitHub sürümü aracılığıyla `install.sh` tarafından otomatik kurulur)*

```bash
# EndeavourOS / Arch Linux için hızlı temel kurulum (veya her şeyi ./install.sh kursun)
sudo pacman -S --needed git stow base-devel ripgrep ttf-hack-nerd

# Ubuntu / Debian için hızlı temel kurulum
sudo apt update && sudo apt install -y git stow build-essential ripgrep curl unzip
```

## Kurulum

### Seçenek A — Otomatik Etkileşimli Kurulum (önerilen)

```bash
git clone [https://github.com/ancalagonblack/dotfiles.git](https://github.com/ancalagonblack/dotfiles.git) ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

Menü üzerinden **Temel Bileşenler** (*Core Essentials*) kurulumunu yapabilir, her paketi (`nvim`, `ghostty`, `foot`, `zsh`, `tmux`) kendi **Kurulum / Stow Ayarı / İsteğe Bağlı Paketler / İsteğe Bağlı Ayarlar** seçenekleriyle tek tek yönetebilir veya **Tümünü Kur ve Ayarla** (*Install & Setup All*) seçeneğini çalıştırabilirsiniz.

### Seçenek B — Manuel Stow / Sembolik Bağlantılar

1. **Depoyu klonlayın ve varsa mevcut yapılandırmalarınızı yedekleyin:**
   ```bash
   git clone [https://github.com/ancalagonblack/dotfiles.git](https://github.com/ancalagonblack/dotfiles.git) ~/.dotfiles

   mv ~/.zshrc ~/.zshrc.bak 2>/dev/null || true
   for dir in nvim ghostty foot zsh tmux; do
     mv "$HOME/.config/$dir" "$HOME/.config/${dir}.bak" 2>/dev/null || true
   done
   ```

2. **`~/.dotfiles` klasörünü `~/` ve `~/.config` altına bağlayın:**
   ```bash
   mkdir -p ~/.config

   # GNU Stow ile (önerilen)
   cd ~/.dotfiles && stow nvim ghostty foot zsh tmux

   # Veya manuel sembolik bağlantılar
   ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
   for dir in nvim ghostty foot zsh tmux; do
     ln -s ~/.dotfiles/$dir/.config/$dir ~/.config/$dir
   done
   ```

3. **Doğrulayın ve başlatın:**
   ```bash
   foot --check-config       # İsteğe bağlı: Foot yapılandırmasını doğrula
   ghostty +validate-config  # İsteğe bağlı: Ghostty yapılandırmasını doğrula
   nvim                      # lazy.nvim eklentilerini otomatik kurar
   ```

> [!NOTE]
> İlk açılışta `lazy.nvim` kendini otomatik olarak kurar ve tüm Neovim eklentilerini indirir (`:Lazy restore`, `lazy-lock.json` ile sürüm eşleşmesi sağlar). Tmux için TPM eklentilerini kurmak üzere önce `Ctrl+b`, ardından `Shift+i` tuşlarına basın; ilk `tmux-resurrect` anlık görüntüsünü oluşturmak için ise bir kez `Ctrl+b`, ardından `Ctrl+s` tuşlarına basın.

> [!TIP]
> **Kendi Neovim ayarlarınızı bozmadan denemek ister misiniz?**
> ```bash
> git clone [https://github.com/ancalagonblack/dotfiles.git](https://github.com/ancalagonblack/dotfiles.git) ~/.dotfiles-test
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
| **Kurulum Aracı** | `install.sh` (Arch/EndeavourOS `pacman`/`yay` ve Ubuntu/Debian `apt`, `gum` TUI, Stow yardımcısı) |
| **Kabuk ve Komut İstemi** | `Zsh` + `Starship` (`starship.toml`, `aliases.zsh`, `eza`, `bat`, `zoxide`) |
| **Çoklayıcı (Multiplexer)** | `Tmux` + `TPM` (`tmux.conf`, `tmux-sensible`, `tmux-resurrect`, `tmux-continuum`) |
| **Terminal (Ghostty)** | `Ghostty` (`config.ghostty`, GPU hızlandırmalı terminal) |
| **Terminal (Foot)** | `Foot` (`foot.ini`, hafif Wayland terminali) |
| **Eklenti Yöneticisi** | `folke/lazy.nvim` (taşınabilirlik için `rocks` devre dışı) |
| **LSP ve Araçlar** | Yerleşik `vim.lsp` + `neovim/nvim-lspconfig` + `mason-org/mason.nvim` + `mason-lspconfig.nvim` |
| **Otomatik Tamamlama** | `saghen/blink.cmp` + `rafamadriz/friendly-snippets` |
| **Sözdizimi (AST)** | `nvim-treesitter/nvim-treesitter` (Neovim `0.11` için `master` dalı) |
| **Gezinme ve Arama** | `nvim-telescope/telescope.nvim` · `ThePrimeagen/harpoon` (`harpoon2`) |
| **Git ve Geri Alma** | `tpope/vim-fugitive` · Yerleşik `:Undotree` (`0.12+`) / `mbbill/undotree` (`0.11`) |
| **Temalar** | `ashen` (varsayılan), `mfd-scarlet`, `carbonfox` / `nightfox`, `iceberg`, `oxocarbon`, `rose-pine`, `gruvbox`, `melange`, `neg`, `cyberpunk` |

</details>

<details>
<summary><strong>Tüm Kısayollar</strong> (Neovim Leader: <code>&lt;Space&gt;</code> · Tmux Prefix: <code>&lt;Ctrl+b&gt;</code>)</summary>

| Kategori | Kısayol | Açıklama |
| :--- | :--- | :--- |
| **Dosyalar** | `<leader>pv` | Netrw dosya gezginini aç (`:Ex`) |
| **Telescope** | `<leader>pf` / `<C-p>` / `<leader>ps` / `<leader>vh` | Dosya bul / Git dosyaları / Metin ara / Yardım etiketleri |
| **Harpoon 2** | `<leader>a` / `<C-e>` | Dosya işaretle / Hızlı menüyü aç-kapat |
| | `<C-h>` `<C-j>` `<C-k>` `<C-l>` | İşaretli `1`–`4` arası dosyalara geç |
| **Git** | `<leader>gs` | Fugitive'i aç (`:Git`) |
| **Geri Alma** | `<leader>u` | Undotree penceresini aç/kapat |
| **LSP** | `gd` / `K` / `<leader>vrr` / `<leader>vws` | Tanıma git / Belgeyi gör / Referanslar / Çalışma alanı sembolleri |
| | `<leader>vca` / `<leader>vrn` / `<leader>f` | Kod aksiyonu / Yeniden adlandır / Dosyayı formatla |
| | `<leader>vd` / `<leader>zig` / `<C-h>` *(Insert)* | Hata penceresi / LSP'yi yeniden başlat / İmza yardımı |
| **Düzenleme** | `J` / `K` *(Visual)* | Seçili satırları aşağı / yukarı taşı |
| | `<C-d>` / `<C-u>` / `n` / `N` | İmleci ortalayarak kaydırma ve arama geçişi |
| | `<leader>p` / `<leader>y` / `<leader>d` | Register'ı bozmadan yapıştır / Sistem panosuna kopyala / Boşa sil |
| **Araçlar** | `<leader>s` / `<leader>x` / `<leader>ee` | İmleç altındaki kelimeyi değiştir / `chmod +x` / Go hata bloğu |
| **Yapılandırma** | `<leader>l` / `<leader>vpp` / `<leader><leader>` | Lazy arayüzü / Eklentiler klasörü / Mevcut dosyayı yeniden yükle (`source`) |
| **Tmux (`Prefix = Ctrl+b`)** | `Prefix + \|` / `Prefix + -` | Dikey / yatay böl (mevcut dizini korur) |
| | `Prefix + h/j/k/l` · `H/J/K/L` | Bölme seç / Bölme boyutlandır |
| | `Prefix + z` / `Prefix + c` | Bölmeyi büyüt-küçült / Yeni pencere (mevcut dizini korur) |
| | `Prefix + [` (`v` / `y`) | Vi kopyalama modu (seç / kopyala) |
| | `Prefix + r` / `Prefix + I` | `tmux.conf`'u yeniden yükle / TPM eklentilerini kur |
| | `Prefix + Ctrl+s` / `Ctrl+r` | `tmux-resurrect` oturumunu kaydet / geri yükle |
| **Tema** | `:lua ColorMyPencils("carbonfox")` | Saydam arka planlı tema önizle (`ashen` varsayılan) |

</details>

---

## Uyumluluk Notları

- **Neovim `0.11.x` ve `0.12+`:** `lua/plugins/treesitter.lua` dosyası Neovim `0.11` uyumluluğu için `branch = "master"` kullanır (`0.12+` kullanıcıları isterse `branch = "main"` yapısına geçebilir). Undotree ise Neovim `0.12` varsa yerleşik `:Undotree` aracını, `0.11` üzerinde otomatik olarak `mbbill/undotree` eklentisini kullanır.
- **Yeni araç ekleme:** `$HOME` dizinini yansıtan yeni klasörler ekleyip (ör. `tmux/.config/tmux/tmux.conf`, `zsh/.zshrc`) `stow tmux zsh` komutuyla bağlayabilirsiniz.
