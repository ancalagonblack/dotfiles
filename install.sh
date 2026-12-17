#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="/tmp/dotfiles-install.log"
DISTRO=""
PKG_MGR=""
AUR_HELPER=""
USE_GUM=0

# Gum hex palette (EndeavourOS / Cyan-Blue)
C_PRIMARY="#38BDF8"   # Sky cyan
C_ACCENT="#7F7FFF"    # EndeavourOS indigo-blue
C_OK="#2DD4BF"        # Mint-teal
C_TEXT="#E2E8F0"      # Ice white

# Matching 24-bit TrueColor ANSI escapes (instant rendering, 0 subprocesses)
T_CYAN='\033[38;2;56;189;248m'
T_INDIGO='\033[38;2;127;127;255m'
T_BORDER='\033[38;2;2;132;199m'
T_OK='\033[38;2;45;212;191m'
T_WARN='\033[38;2;251;191;36m'
T_ERR='\033[38;2;251;113;133m'
T_TEXT='\033[38;2;226;232;240m'
T_MUTED='\033[38;2;100;116;139m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

log_info() { echo -e "  ${T_CYAN}${BOLD}[INFO]${RESET} ${T_TEXT}$*${RESET}"; }
log_ok()   { echo -e "  ${T_OK}${BOLD}[ OK ]${RESET} ${T_TEXT}$*${RESET}"; }
log_warn() { echo -e "  ${T_WARN}${BOLD}[WARN]${RESET} ${T_TEXT}$*${RESET}"; }
log_err()  { echo -e "  ${T_ERR}${BOLD}[ERR ]${RESET} ${T_TEXT}$*${RESET}"; }

pause() {
    echo ""
    echo -en "  ${T_MUTED}${DIM}Press any key to continue...${RESET}"
    read -rsn1 _ || true
    echo ""
}

# ------------------------------------------------------------------------------
# 1. System & Status Inspection
# ------------------------------------------------------------------------------
detect_system() {
    if [[ -f /etc/os-release ]]; then
        # shellcheck source=/dev/null
        source /etc/os-release
        DISTRO="${ID:-unknown}"
    fi

    if command -v pacman &>/dev/null; then
        PKG_MGR="pacman"
        if command -v yay &>/dev/null; then AUR_HELPER="yay"
        elif command -v paru &>/dev/null; then AUR_HELPER="paru"
        fi
    elif command -v apt-get &>/dev/null; then
        PKG_MGR="apt"
    else
        log_err "Unsupported package manager (supports pacman and apt)."
        exit 1
    fi
}

pkg_installed() { command -v "$1" &>/dev/null; }

is_stowed() {
    local pkg="$1"
    [[ -d "$DOTFILES_DIR/$pkg" ]] || return 1
    [[ -L "$HOME/.config/$pkg" ]] && return 0

    if [[ -d "$DOTFILES_DIR/$pkg/.config/$pkg" && -d "$HOME/.config/$pkg" ]]; then
        local f
        for f in "$DOTFILES_DIR/$pkg/.config/$pkg"/*; do
            [[ -e "$f" && -L "$HOME/.config/$pkg/$(basename "$f")" ]] && return 0
        done
    fi

    local topfile name
    for topfile in "$DOTFILES_DIR/$pkg"/.*; do
        name="$(basename "$topfile")"
        [[ "$name" == "." || "$name" == ".." || "$name" == ".config" ]] && continue
        [[ -L "$HOME/$name" ]] && return 0
    done
    return 1
}

# ------------------------------------------------------------------------------
# 2. Spinner & Package Runner
# ------------------------------------------------------------------------------
spin_cmd() {
    local title="$1"; shift
    local rc=0
    : > "$LOG_FILE"

    if [[ $USE_GUM -eq 1 ]]; then
        gum spin \
            --spinner dot \
            --spinner.foreground "$C_PRIMARY" \
            --title.foreground "$C_TEXT" \
            --title " $title" \
            -- bash -c 'exec >"$1" 2>&1; shift; "$@"' _ "$LOG_FILE" "$@" || rc=$?
    else
        echo -e "  ${T_CYAN}▸${RESET} $title"
        "$@" >"$LOG_FILE" 2>&1 || rc=$?
    fi

    if [[ $rc -ne 0 ]]; then
        log_err "Failed ($title). Last 15 log lines:"
        echo -e "  ${T_MUTED}────────────────────────────────────────${RESET}"
        tail -n 15 "$LOG_FILE" || true
        echo -e "  ${T_MUTED}────────────────────────────────────────${RESET}"
        return "$rc"
    fi
}

install_pkgs() {
    local pkgs=("$@")
    [[ ${#pkgs[@]} -eq 0 ]] && return 0
    sudo -v

    if [[ "$PKG_MGR" == "pacman" ]]; then
        spin_cmd "Installing via pacman: ${pkgs[*]}" \
            sudo pacman -S --needed --noconfirm "${pkgs[@]}"
    elif [[ "$PKG_MGR" == "apt" ]]; then
        spin_cmd "Installing via apt: ${pkgs[*]}" \
            bash -c 'sudo apt-get update -qq && sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "$@"' _ "${pkgs[@]}"
    fi
}

install_aur_pkg() {
    local pkg="$1"
    if [[ -n "$AUR_HELPER" ]]; then
        sudo -v
        spin_cmd "Installing AUR package: $pkg" "$AUR_HELPER" -S --needed --noconfirm "$pkg"
    else
        log_warn "No AUR helper (yay/paru) found for '$pkg'."
    fi
}

install_hack_nerd_font() {
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs ttf-hack-nerd
    else
        install_pkgs curl unzip fontconfig
        local font_dir="$HOME/.local/share/fonts/HackNerdFont"
        mkdir -p "$font_dir"
        spin_cmd "Downloading Hack Nerd Font" bash -c '
            tmpzip=$(mktemp /tmp/hack-nerd-XXXXXX.zip)
            curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip" -o "$tmpzip" &&
            unzip -oq "$tmpzip" -d "$1" &&
            rm -f "$tmpzip" &&
            fc-cache -f "$1"
        ' _ "$font_dir"
    fi
    log_ok "Hack Nerd Font installed."
}

# ------------------------------------------------------------------------------
# 3. Instant Fancy TUI (TrueColor printf + Gum Picker)
# ------------------------------------------------------------------------------
init_tui() {
    if command -v gum &>/dev/null; then
        USE_GUM=1
        return
    fi

    echo -e "  ${T_BORDER}╭────────────────────────────────────────────────────────╮${RESET}"
    echo -e "  ${T_BORDER}│${RESET}  ${BOLD}Upgrade TUI:${RESET} Install ${T_CYAN}gum${RESET} for arrow-key menus & spinners? ${T_BORDER}│${RESET}"
    echo -e "  ${T_BORDER}╰────────────────────────────────────────────────────────╯${RESET}"
    read -rp "  Install 'gum' now? [Y/n]: " ans
    if [[ "${ans:-Y}" =~ ^[Yy]$ ]]; then
        if [[ "$PKG_MGR" == "pacman" ]]; then
            sudo pacman -S --needed --noconfirm gum && USE_GUM=1
        elif [[ "$PKG_MGR" == "apt" ]]; then
            sudo apt-get update -qq
            sudo apt-get install -y curl gpg ca-certificates
            sudo mkdir -p /etc/apt/keyrings
            curl -fsSL https://repo.charm.sh/apt/gpg.key | sudo gpg --yes --dearmor -o /etc/apt/keyrings/charm.gpg
            echo "deb [signed-by=/etc/apt/keyrings/charm.gpg] https://repo.charm.sh/apt/ * *" | sudo tee /etc/apt/sources.list.d/charm.list >/dev/null
            sudo apt-get update -qq && sudo apt-get install -y gum && USE_GUM=1
        fi
    fi
}

build_status_bar() {
    local modules=(nvim ghostty foot zsh tmux)
    local mod color icon pills=""
    for mod in "${modules[@]}"; do
        if pkg_installed "$mod" && is_stowed "$mod"; then
            color="$T_OK"; icon="●"
        elif pkg_installed "$mod" || is_stowed "$mod"; then
            color="$T_WARN"; icon="◐"
        else
            color="$T_MUTED"; icon="○"
        fi
        pills+=$(printf "${color}%s %-7s${RESET}   " "$icon" "$mod")
    done

    echo -e "  ${T_MUTED}╭─ ${T_INDIGO}${BOLD}MODULES${RESET} ${T_MUTED}─────────────────────── ${T_OK}● ready  ${T_WARN}◐ partial  ${T_MUTED}○ off ─╮${RESET}"
    echo -e "  ${T_MUTED}│${RESET}  ${pills%   }  ${T_MUTED}│${RESET}"
    echo -e "  ${T_MUTED}╰─────────────────────────────────────────────────────────────╯${RESET}\n"
}

tui_banner() {
    printf '\033[2J\033[H'
    local cols aur_label os_lbl repo_lbl
    cols=$(tput cols 2>/dev/null || echo 80)
    aur_label="${AUR_HELPER:-none}"
    os_lbl="${DISTRO} (${PKG_MGR})"
    repo_lbl="${DOTFILES_DIR/#$HOME/\~}"

    local art=(
        ' ____   ___ _____ _____ ___ _     _____ ____'
        '|  _ \ / _ \_   _|  ___|_ _| |   | ____/ ___|'
        '| | | | | | || | | |_   | || |   |  _| \___ \'
        '| |_| | |_| || | |  _|  | || |___| |___ ___) |'
        '|____/ \___/ |_| |_|   |___|_____|_____|____/'
    )

    local sys=(
        "${T_BORDER}╭─ ${T_INDIGO}${BOLD}SYSTEM${RESET} ${T_BORDER}────────────────────────╮${RESET}"
        "${T_BORDER}│${RESET} ${T_INDIGO}OS   ${RESET} ${T_TEXT}$(printf '%-25s' "${os_lbl:0:25}")${RESET} ${T_BORDER}│${RESET}"
        "${T_BORDER}│${RESET} ${T_INDIGO}AUR  ${RESET} ${T_TEXT}$(printf '%-25s' "${aur_label:0:25}")${RESET} ${T_BORDER}│${RESET}"
        "${T_BORDER}│${RESET} ${T_INDIGO}Repo ${RESET} ${T_TEXT}$(printf '%-25s' "${repo_lbl:0:25}")${RESET} ${T_BORDER}│${RESET}"
        "${T_BORDER}╰─────────────────────────────────╯${RESET}"
    )

    echo ""
    if (( cols >= 88 )); then
        local i
        for i in 0 1 2 3 4; do
            printf "  ${T_CYAN}${BOLD}%-48s${RESET}%b\n" "${art[$i]}" "${sys[$i]}"
        done
    else
        local line
        for line in "${art[@]}"; do
            echo -e "  ${T_CYAN}${BOLD}${line}${RESET}"
        done
        echo ""
        for line in "${sys[@]}"; do
            echo -e "  $line"
        done
    fi
    echo ""
    build_status_bar
}

tui_pkg_card() {
    local pkg="$1"
    local bin_lbl stow_lbl src_lbl bin_col stow_col

    if pkg_installed "$pkg"; then
        bin_lbl="installed"; bin_col="$T_OK"
    else
        bin_lbl="missing"; bin_col="$T_MUTED"
    fi

    if is_stowed "$pkg"; then
        stow_lbl="linked"; stow_col="$T_OK"
    else
        stow_lbl="not stowed"; stow_col="$T_WARN"
    fi

    if [[ -d "$DOTFILES_DIR/$pkg" ]]; then
        src_lbl="${DOTFILES_DIR/#$HOME/\~}/$pkg"
    else
        src_lbl="not created yet"
    fi

    echo -e "  ${T_BORDER}╭─ ${T_CYAN}${BOLD}MODULE: $(printf '%-10s' "$pkg")${RESET} ${T_BORDER}─────────────────────────────────╮${RESET}"
    printf "  ${T_BORDER}│${RESET}  ${T_INDIGO}Binary:${RESET} ${bin_col}%-12s${RESET} ${T_MUTED}│${RESET}  ${T_INDIGO}Stow:${RESET} ${stow_col}%-20s${RESET} ${T_BORDER}│${RESET}\n" "$bin_lbl" "$stow_lbl"
    printf "  ${T_BORDER}│${RESET}  ${T_INDIGO}Source:${RESET} ${T_TEXT}%-42s${RESET} ${T_BORDER}│${RESET}\n" "${src_lbl:0:42}"
    echo -e "  ${T_BORDER}╰─────────────────────────────────────────────────────╯${RESET}\n"
}

tui_choose() {
    local header="$1"; shift
    local options=("$@")

    if [[ $USE_GUM -eq 1 ]]; then
        gum choose \
            --header "$header" \
            --cursor "▸ " \
            --padding "0 2" \
            --header.foreground "$C_ACCENT" \
            --cursor.foreground "$C_PRIMARY" \
            --selected.foreground "$C_PRIMARY" \
            --item.foreground "$C_TEXT" \
            "${options[@]}" || true
    else
        echo -e "  ${BOLD}${T_INDIGO}$header${RESET}" >&2
        local i=1
        for opt in "${options[@]}"; do
            echo -e "    ${T_CYAN}$i)${RESET} $opt" >&2
            i=$((i + 1))
        done
        local idx
        echo "" >&2
        read -rp "  ▸ Select [1-${#options[@]}]: " idx
        if [[ "$idx" =~ ^[0-9]+$ ]] && (( idx >= 1 && idx <= ${#options[@]} )); then
            echo "${options[$((idx - 1))]}"
        fi
    fi
}

tui_multi() {
    local header="$1"; shift
    local options=("$@")

    if [[ $USE_GUM -eq 1 ]]; then
        gum choose \
            --no-limit \
            --header "$header (Space/Tab toggle, Enter confirm)" \
            --cursor "▸ " \
            --cursor-prefix "○ " \
            --selected-prefix "● " \
            --unselected-prefix "○ " \
            --padding "0 2" \
            --header.foreground "$C_ACCENT" \
            --cursor.foreground "$C_PRIMARY" \
            --selected.foreground "$C_OK" \
            --item.foreground "$C_TEXT" \
            "${options[@]}" || true
    else
        echo -e "  ${BOLD}${T_INDIGO}$header${RESET} ${T_MUTED}(space-separated numbers, 'all', or Enter to skip)${RESET}" >&2
        local i=1
        for opt in "${options[@]}"; do
            echo -e "    ${T_CYAN}$i)${RESET} $opt" >&2
            i=$((i + 1))
        done
        local input
        echo "" >&2
        read -rp "  ▸ Select: " input
        [[ -z "$input" ]] && return 0
        if [[ "$input" == "all" ]]; then
            printf '%s\n' "${options[@]}"
            return 0
        fi
        for token in $input; do
            if [[ "$token" =~ ^[0-9]+$ ]] && (( token >= 1 && token <= ${#options[@]} )); then
                echo "${options[$((token - 1))]}"
            fi
        done
    fi
}

tui_confirm() {
    local prompt="$1"
    if [[ $USE_GUM -eq 1 ]]; then
        gum confirm \
            --prompt.foreground "$C_TEXT" \
            --selected.background "$C_PRIMARY" \
            --selected.foreground "#0F172A" \
            "$prompt"
    else
        local ans
        read -rp "  $prompt [y/N]: " ans
        [[ "$ans" =~ ^[Yy]$ ]]
    fi
}

# ------------------------------------------------------------------------------
# 4. Safe GNU Stow & Shell RC Helpers
# ------------------------------------------------------------------------------
backup_if_conflict() {
    local target="$1"
    if [[ -e "$target" && ! -L "$target" ]]; then
        local bak="${target}.bak.$(date +%Y%m%d_%H%M%S)"
        log_warn "Backing up existing $target -> $bak"
        mv "$target" "$bak"
    fi
}

stow_package() {
    local pkg="$1"
    if [[ ! -d "$DOTFILES_DIR/$pkg" ]]; then
        log_err "Folder '$DOTFILES_DIR/$pkg' does not exist yet! Add your $pkg config files first."
        return 1
    fi

    if ! command -v stow &>/dev/null; then
        log_info "GNU Stow is required; installing..."
        install_pkgs stow
    fi

    if [[ -d "$DOTFILES_DIR/$pkg/.config/$pkg" ]]; then
        mkdir -p "$HOME/.config"
        backup_if_conflict "$HOME/.config/$pkg"
    fi

    local topfile name
    for topfile in "$DOTFILES_DIR/$pkg"/.*; do
        name="$(basename "$topfile")"
        [[ "$name" == "." || "$name" == ".." || "$name" == ".config" ]] && continue
        backup_if_conflict "$HOME/$name"
    done

    spin_cmd "Stowing $pkg symlinks" bash -c 'cd "$1" && stow -R "$2"' _ "$DOTFILES_DIR" "$pkg"
    log_ok "Stowed '$pkg' successfully."
}

append_line_once() {
    local line="$1" file="$2"
    touch "$file"
    if grep -Fq "$line" "$file"; then
        log_info "Already present in $file: $line"
    else
        echo "$line" >> "$file"
        log_ok "Added to $file: $line"
    fi
}

active_shell_rc() {
    if [[ -L "$HOME/.zshrc" ]]; then
        echo "$HOME/.zshrc.local"
    elif [[ -f "$HOME/.zshrc" ]] || [[ "${SHELL:-}" == *"zsh" ]]; then
        echo "$HOME/.zshrc"
    else
        echo "$HOME/.bashrc"
    fi
}

# ------------------------------------------------------------------------------
# 5. Core Essentials
# ------------------------------------------------------------------------------
install_core_essentials() {
    log_info "Installing core essentials + Hack Nerd Font..."
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs git stow curl unzip base-devel ripgrep ttf-hack-nerd
    else
        install_pkgs git stow curl unzip build-essential ripgrep
        install_hack_nerd_font
    fi
    log_ok "Core essentials ready."
}

check_essentials_on_start() {
    local missing=() cmd
    for cmd in git stow curl; do
        command -v "$cmd" &>/dev/null || missing+=("$cmd")
    done

    if [[ ${#missing[@]} -gt 0 ]]; then
        log_warn "Missing core essentials: ${missing[*]}"
        if tui_confirm "Install core essentials (${missing[*]}) right now?"; then
            install_core_essentials
        fi
    fi
}

# ------------------------------------------------------------------------------
# 6. Package Modules
# ------------------------------------------------------------------------------

# --- NVIM ---
nvim_install() {
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs neovim ripgrep gcc nodejs npm unzip
    else
        install_pkgs neovim ripgrep gcc g++ nodejs npm unzip
        log_warn "Older Ubuntu LTS apt may ship Neovim < 0.11. Verify with 'nvim --version'."
    fi
    log_ok "Neovim & LSP/Treesitter essentials installed."
}

nvim_setup() {
    stow_package "nvim" || return 1
    log_info "Launch 'nvim' to bootstrap lazy.nvim plugins (or run ':Lazy restore')."
}

nvim_optional_pkgs() {
    local picks item
    picks=$(tui_multi "Neovim Optional Packages" "fd" "lazygit" "clipboard (wl-clipboard/xclip)" "python3-venv")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            fd) [[ "$PKG_MGR" == "pacman" ]] && install_pkgs fd || install_pkgs fd-find ;;
            lazygit)
                [[ "$PKG_MGR" == "pacman" ]] && install_pkgs lazygit || log_warn "Install lazygit from GitHub releases on older Ubuntu."
                ;;
            "clipboard (wl-clipboard/xclip)") install_pkgs wl-clipboard xclip ;;
            python3-venv) [[ "$PKG_MGR" == "pacman" ]] && install_pkgs python || install_pkgs python3-venv python3-pip ;;
        esac
    done 3<<< "$picks"
}

nvim_optional_settings() {
    local rc picks item
    rc="$(active_shell_rc)"
    picks=$(tui_multi "Neovim Optional Settings (writes to $rc)" \
        "alias vim='nvim'" \
        "alias vi='nvim'" \
        "export EDITOR='nvim' & VISUAL='nvim'")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "alias vim='nvim'") append_line_once "alias vim='nvim'" "$rc" ;;
            "alias vi='nvim'")  append_line_once "alias vi='nvim'" "$rc" ;;
            "export EDITOR='nvim' & VISUAL='nvim'")
                append_line_once "export EDITOR='nvim'" "$rc"
                append_line_once "export VISUAL='nvim'" "$rc"
                ;;
        esac
    done 3<<< "$picks"
}

# --- GHOSTTY ---
ghostty_install() {
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs ghostty
    elif apt-cache show ghostty &>/dev/null; then
        install_pkgs ghostty
    else
        log_warn "Ghostty is not in your default apt repositories."
        if tui_confirm "Install via community PPA (ppa:mkasberg/ghostty-ubuntu)?"; then
            sudo -v
            spin_cmd "Adding Ghostty PPA & installing" \
                bash -c 'sudo add-apt-repository -y ppa:mkasberg/ghostty-ubuntu && sudo apt-get update -qq && sudo apt-get install -y ghostty'
        fi
    fi
    log_ok "Ghostty installation step finished."
}

ghostty_setup() {
    stow_package "ghostty" || return 1
    if command -v ghostty &>/dev/null; then
        ghostty +validate-config && log_ok "Ghostty config validated." || log_warn "Check Ghostty config warnings above."
    fi
}

ghostty_optional_pkgs() {
    local picks item
    picks=$(tui_multi "Ghostty Optional Packages" "Hack Nerd Font" "starship")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "Hack Nerd Font") install_hack_nerd_font ;;
            starship)
                [[ "$PKG_MGR" == "pacman" ]] && install_pkgs starship || curl -sS https://starship.rs/install.sh | sh -s -- -y
                ;;
        esac
    done 3<<< "$picks"
}

ghostty_optional_settings() {
    local picks item
    picks=$(tui_multi "Ghostty Optional Settings" "Validate config now" "Reload shortcut hint")
    [[ -z "$picks" ]] && return 0
    while IFS= read -r -u 3 item; do
        case "$item" in
            "Validate config now") ghostty +validate-config || true ;;
            "Reload shortcut hint") log_info "Press Ctrl+Shift+, inside Ghostty to reload config live." ;;
        esac
    done 3<<< "$picks"
}

# --- FOOT ---
foot_install() {
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs foot libnotify
    else
        install_pkgs foot libnotify-bin
    fi
    log_ok "Foot & notification essentials installed."
}

foot_setup() {
    stow_package "foot" || return 1
    if command -v foot &>/dev/null; then
        foot --check-config && log_ok "Foot config validated." || log_warn "Foot config check reported issues."
    fi
}

foot_optional_pkgs() {
    local picks item
    picks=$(tui_multi "Foot Optional Packages" "Hack Nerd Font" "wl-clipboard (Wayland copy/paste)")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "Hack Nerd Font") install_hack_nerd_font ;;
            "wl-clipboard (Wayland copy/paste)") install_pkgs wl-clipboard ;;
        esac
    done 3<<< "$picks"
}

foot_optional_settings() {
    local foot_ini="$DOTFILES_DIR/foot/.config/foot/foot.ini"
    [[ ! -f "$foot_ini" ]] && { log_warn "$foot_ini not found."; return 1; }

    local picks item
    picks=$(tui_multi "Foot Optional Settings" \
        "Use Hack Nerd Font (size 12)" \
        "Enable transparency (alpha=0.85)" \
        "Reset opaque (alpha=1.0)")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "Use Hack Nerd Font (size 12)")
                sed -i -E 's/^[[:space:]]*#?[[:space:]]*font=.*/ font=Hack Nerd Font:size=12/' "$foot_ini"
                log_ok "Set font=Hack Nerd Font:size=12 in $foot_ini"
                ;;
            "Enable transparency (alpha=0.85)")
                sed -i -E 's/^[[:space:]]*#?[[:space:]]*alpha=.*/ alpha=0.85/' "$foot_ini"
                log_ok "Set alpha=0.85 in $foot_ini"
                ;;
            "Reset opaque (alpha=1.0)")
                sed -i -E 's/^[[:space:]]*#?[[:space:]]*alpha=.*/ alpha=1.0/' "$foot_ini"
                log_ok "Set alpha=1.0 in $foot_ini"
                ;;
        esac
    done 3<<< "$picks"
}

# --- ZSH ---
zsh_install() {
    install_pkgs zsh git curl
    if [[ "$PKG_MGR" == "pacman" ]]; then
        install_pkgs starship
    else
        command -v starship &>/dev/null || curl -sS https://starship.rs/install.sh | sh -s -- -y
    fi
    log_ok "Zsh & Starship essentials installed."
}

zsh_setup() {
    stow_package "zsh" || return 1
}

zsh_optional_pkgs() {
    local picks item
    picks=$(tui_multi "Zsh Optional Packages" "eza" "bat" "zoxide" "zsh-autosuggestions & zsh-syntax-highlighting")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            eza)    install_pkgs eza ;;
            bat)    install_pkgs bat ;;
            zoxide) install_pkgs zoxide ;;
            "zsh-autosuggestions & zsh-syntax-highlighting")
                install_pkgs zsh-autosuggestions zsh-syntax-highlighting
                ;;
        esac
    done 3<<< "$picks"
}

zsh_optional_settings() {
    local zshrc="$DOTFILES_DIR/zsh/.zshrc"
    local picks item
    picks=$(tui_multi "Zsh Optional Settings" \
        "Set zsh as default login shell (chsh)" \
        "Use Vi keybindings (bindkey -v)" \
        "Use Emacs keybindings (bindkey -e)")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "Set zsh as default login shell (chsh)")
                local zsh_bin
                zsh_bin="$(command -v zsh || true)"
                if [[ -z "$zsh_bin" ]]; then
                    log_warn "zsh is not installed yet-run Installation first"
                else

                    grep -Fxq "$zsh_bin" /etc/shells 2>/dev/null || echo "$zsh_bin" | sudo tee -a /etc/shells >/dev/null
                    sudo chsh -s "$zsh_bin" "$USER" || sudo usermod -s "$zsh_bin" "$USER"
                    log_ok "Default shell set to $zsh_bin (log out & back in to take effect)."
                fi 
                ;;
            "Use Vi keybindings (bindkey -v)")
                [[ -f "$zshrc" ]] && sed -i -E 's/^bindkey -[ev]/bindkey -v/' "$zshrc"
                log_ok "Switched .zshrc to Vi mode."
                ;;
            "Use Emacs keybindings (bindkey -e)")
                [[ -f "$zshrc" ]] && sed -i -E 's/^bindkey -[ev]/bindkey -e/' "$zshrc"
                log_ok "Switched .zshrc to Emacs mode."
                ;;
        esac
    done 3<<< "$picks"
}

# --- TMUX ---
tmux_install() {
    install_pkgs tmux git
    local tpm_dir="$HOME/.tmux/plugins/tpm"
    if [[ ! -d "$tpm_dir" ]]; then
        spin_cmd "Cloning Tmux Plugin Manager (TPM)" \
            git clone https://github.com/tmux-plugins/tpm "$tpm_dir"
        log_ok "Installed TPM into $tpm_dir"
    else
        log_info "TPM already installed."
    fi
}

tmux_setup() {
    stow_package "tmux" || return 1
}

tmux_optional_pkgs() {
    local picks item
    picks=$(tui_multi "Tmux Optional Packages" "zoxide" "clipboard (wl-clipboard/xclip)" "sesh (Arch/AUR)")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            zoxide) install_pkgs zoxide ;;
            "clipboard (wl-clipboard/xclip)") install_pkgs wl-clipboard xclip ;;
            "sesh (Arch/AUR)")
                [[ "$PKG_MGR" == "pacman" ]] && install_aur_pkg sesh-bin || log_warn "Install sesh via Go/Homebrew on Debian/Ubuntu."
                ;;
        esac
    done 3<<< "$picks"
}

tmux_optional_settings() {
    local picks item
    picks=$(tui_multi "Tmux Optional Settings" "Install TPM plugins now" "Reload running tmux config")
    [[ -z "$picks" ]] && return 0

    while IFS= read -r -u 3 item; do
        case "$item" in
            "Install TPM plugins now")
                if [[ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]]; then
                    spin_cmd "Installing tmux plugins via TPM" "$HOME/.tmux/plugins/tpm/bin/install_plugins"
                else
                    log_warn "TPM not found—run Installation first."
                fi
                ;;
            "Reload running tmux config")
                tmux source-file "$HOME/.config/tmux/tmux.conf" 2>/dev/null \
                    || tmux source-file "$HOME/.tmux.conf" 2>/dev/null \
                    || log_warn "No running tmux server or config found."
                ;;
        esac
    done 3<<< "$picks"
}

# ------------------------------------------------------------------------------
# 7. Menus
# ------------------------------------------------------------------------------
package_submenu() {
    local pkg="$1"
    while true; do
        tui_banner
        tui_pkg_card "$pkg"
        local action
        action=$(tui_choose "Actions for $pkg" \
            "Installation (app + essentials)" \
            "Setup (stow & validate)" \
            "Optional Packages" \
            "Optional Settings" \
            "Run Installation + Setup" \
            "Back")

        case "$action" in
            "Installation (app + essentials)") "${pkg}_install"; pause ;;
            "Setup (stow & validate)")         "${pkg}_setup"; pause ;;
            "Optional Packages")               "${pkg}_optional_pkgs"; pause ;;
            "Optional Settings")               "${pkg}_optional_settings"; pause ;;
            "Run Installation + Setup")        "${pkg}_install" && "${pkg}_setup"; pause ;;
            "Back"|"")                         return 0 ;;
        esac
    done
}

install_and_setup_all() {
    install_core_essentials
    local pkg
    for pkg in nvim ghostty foot zsh tmux; do
        log_info "=== Processing $pkg ==="
        "${pkg}_install" || true
        if [[ -d "$DOTFILES_DIR/$pkg" ]]; then
            "${pkg}_setup" || true
        else
            log_warn "Skipping stow for '$pkg' (not added to dotfiles yet)."
        fi
    done
    log_ok "All available packages processed!"
}

main_menu() {
    while true; do
        tui_banner
        local choice
        choice=$(tui_choose "Main Menu — Choose a module" \
            "Core Essentials (git, stow, Hack Nerd Font)" \
            "nvim" \
            "ghostty" \
            "foot" \
            "zsh" \
            "tmux" \
            "Install & Setup All" \
            "Exit")

        case "$choice" in
            "Core Essentials (git, stow, Hack Nerd Font)") install_core_essentials; pause ;;
            nvim|ghostty|foot|zsh|tmux)                    package_submenu "$choice" ;;
            "Install & Setup All")                         install_and_setup_all; pause ;;
            "Exit"|"")                                     exit 0 ;;
        esac
    done
}

main() {
    detect_system
    init_tui
    check_essentials_on_start
    main_menu
}

main "$@"
