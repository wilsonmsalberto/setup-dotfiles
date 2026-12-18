#!/bin/bash
#
# VS Code configuration script
#
# Sets up VS Code settings, keybindings, and extensions.
# The extension list is the `vscode "..."` entries of the Brewfile.
#

set -e
set -u
set -o pipefail

# =============================================================================
# Logging (inherit from parent or define)
# =============================================================================

if ! declare -f info >/dev/null 2>&1; then
    info() { echo -e "\033[1;34m[INFO]\033[0m $1"; }
    success() { echo -e "\033[1;32m[SUCCESS]\033[0m $1"; }
    warning() { echo -e "\033[1;33m[WARNING]\033[0m $1"; }
    error() { echo -e "\033[1;31m[ERROR]\033[0m $1"; }
fi

# =============================================================================
# Configuration
# =============================================================================

SCRIPT_DIR="${SCRIPT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
CONFIG_DIR="${CONFIG_DIR:-$SCRIPT_DIR/config}"
DRY_RUN="${DRY_RUN:-false}"
BACKUP_DIR="${BACKUP_DIR:-$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)}"

BREWFILE="$SCRIPT_DIR/Brewfile"
VSCODE_APP="/Applications/Visual Studio Code.app"
VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
VSCODE_CONFIG_DIR="$CONFIG_DIR/vscode"

# The app holds its own CLI: use it when `code` is not in PATH
CODE_BIN="$(command -v code || true)"
if [[ -z "$CODE_BIN" ]]; then
    CODE_BIN="$VSCODE_APP/Contents/Resources/app/bin/code"
fi

# =============================================================================
# Helper Functions
# =============================================================================

# Keeps the path below $HOME: Claude Code also has a file named settings.json
backup_file() {
    local file=$1
    if [[ -e "$file" ]] && [[ ! -L "$file" ]]; then
        local destination="$BACKUP_DIR/${file#"$HOME"/}"
        mkdir -p "$(dirname "$destination")"
        cp -a "$file" "$destination"
        info "Backed up $file to $destination"
    fi
}

create_symlink() {
    local source=$1
    local target=$2

    if [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] Would symlink $source -> $target"
        return 0
    fi

    backup_file "$target"
    mkdir -p "$(dirname "$target")"
    ln -sf "$source" "$target"
    info "Created symlink: $target -> $source"
}

# =============================================================================
# Configuration Functions
# =============================================================================

check_vscode_installed() {
    info "Checking for VS Code installation..."

    if [[ ! -d "$VSCODE_APP" ]]; then
        warning "Visual Studio Code.app not found at $VSCODE_APP"
        warning "Install it with: brew install --cask visual-studio-code"
        return 1
    fi

    info "Visual Studio Code.app found"

    if [[ -x "$CODE_BIN" ]]; then
        info "VS Code CLI: $CODE_BIN"
    else
        warning "VS Code CLI not found: $CODE_BIN"
    fi

    return 0
}

setup_vscode_settings() {
    info "Setting up VS Code settings..."

    create_symlink "$VSCODE_CONFIG_DIR/settings.json" "$VSCODE_USER_DIR/settings.json"
    create_symlink "$VSCODE_CONFIG_DIR/keybindings.json" "$VSCODE_USER_DIR/keybindings.json"

    success "VS Code settings and keybindings linked"
}

list_brewfile_extensions() {
    sed -n 's/^vscode "\([^"]*\)".*/\1/p' "$BREWFILE"
}

install_vscode_extensions() {
    if [[ ! -f "$BREWFILE" ]]; then
        warning "Brewfile not found: $BREWFILE"
        return 0
    fi

    if [[ ! -x "$CODE_BIN" ]]; then
        warning "VS Code CLI not available, skipping extension installation"
        return 0
    fi

    info "Installing VS Code extensions..."

    local installed=0
    local failed=0
    local extension

    while IFS= read -r extension; do
        [[ -z "$extension" ]] && continue

        if [[ "$DRY_RUN" == true ]]; then
            info "[DRY-RUN] Would install extension: $extension"
            installed=$((installed + 1))
            continue
        fi

        if "$CODE_BIN" --install-extension "$extension" >/dev/null 2>&1; then
            installed=$((installed + 1))
        else
            warning "Could not install extension: $extension"
            failed=$((failed + 1))
        fi
    done < <(list_brewfile_extensions)

    success "Extensions complete: $installed installed, $failed failed"
}

# =============================================================================
# Main
# =============================================================================

main() {
    echo ""
    info "Setting up VS Code configuration..."
    echo ""

    if ! check_vscode_installed; then
        error "VS Code is not installed. Please install it first."
        exit 1
    fi

    setup_vscode_settings
    install_vscode_extensions

    echo ""
    success "VS Code configuration complete!"
    echo ""
}

main "$@"
