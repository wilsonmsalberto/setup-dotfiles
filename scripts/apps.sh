#!/bin/bash
#
# Optional GUI applications installation script
#
# Interactive script for installing optional GUI applications.
# The core applications are in the Brewfile, not here.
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

DRY_RUN="${DRY_RUN:-false}"
INSTALL_MODE="${INSTALL_MODE:-interactive}"

# =============================================================================
# Application Categories
# Format: "cask|description" (plain arrays: macOS ships bash 3.2)
# =============================================================================

DEV_TOOLS=(
    "docker-desktop|Containerization platform"
    "bruno|API client"
    "postman|API development platform"
    "tableplus|Database GUI client"
    "android-studio|Android IDE and emulator"
)

BROWSERS=(
    "google-chrome|Google Chrome browser"
    "firefox|Mozilla Firefox browser"
)

COMMUNICATION=(
    "slack|Team communication"
    "zoom|Video meetings"
    "discord|Voice and text chat"
)

PRODUCTIVITY=(
    "1password|Password manager"
    "claude|Claude desktop app"
    "figma|Design tool"
    "framer|Website builder"
    "notion|Notes and docs"
    "obsidian|Markdown knowledge base"
    "anytype|Local-first notes"
)

MEDIA=(
    "vlc|Media player"
    "spotify|Music streaming"
)

UTILITIES=(
    "the-unarchiver|Archive extractor"
    "swiftbar|Menu bar scripts"
    "proton-drive|Encrypted cloud storage"
    "logi-options+|Logitech device settings"
)

CATEGORIES=(
    "Development Tools|DEV_TOOLS"
    "Browsers|BROWSERS"
    "Communication|COMMUNICATION"
    "Productivity|PRODUCTIVITY"
    "Media|MEDIA"
    "Utilities|UTILITIES"
)

# =============================================================================
# Helper Functions
# =============================================================================

is_installed() {
    local cask=$1
    brew list --cask "$cask" &>/dev/null
}

install_cask() {
    local cask=$1
    local description=$2

    if [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] Would install $cask"
        return 0
    fi

    if is_installed "$cask"; then
        info "$cask is already installed"
        return 0
    fi

    info "Installing $cask ($description)..."
    if brew install --cask "$cask"; then
        success "$cask installed"
    else
        warning "$cask was not installed. If the app exists already, Homebrew does not replace it."
    fi
}

# Prints the entries of the array with the given name, one per line
category_entries() {
    local array_name=$1
    eval "printf '%s\n' \"\${${array_name}[@]}\""
}

# =============================================================================
# Category Installation Functions
# =============================================================================

install_all_in_category() {
    local array_name=$1
    local entry

    while IFS= read -r entry; do
        install_cask "${entry%%|*}" "${entry#*|}"
    done < <(category_entries "$array_name")
}

install_category() {
    local category_name=$1
    local array_name=$2
    local entry
    local cask
    local answer

    echo ""
    info "$category_name:"
    echo ""

    while IFS= read -r entry; do
        cask="${entry%%|*}"
        if is_installed "$cask"; then
            echo "  [x] $cask - ${entry#*|}"
        else
            echo "  [ ] $cask - ${entry#*|}"
        fi
    done < <(category_entries "$array_name")

    echo ""
    read -r -p "Install all $category_name apps? [y/N/select] " answer

    case $answer in
        [Yy]|[Yy][Ee][Ss])
            install_all_in_category "$array_name"
            ;;
        [Ss]|[Ss][Ee][Ll][Ee][Cc][Tt])
            # File descriptor 3 keeps stdin free for the questions
            while IFS= read -r entry <&3; do
                cask="${entry%%|*}"
                if ! is_installed "$cask"; then
                    read -r -p "  Install $cask? [y/N] " answer
                    if [[ "$answer" =~ ^[Yy] ]]; then
                        install_cask "$cask" "${entry#*|}"
                    fi
                fi
            done 3< <(category_entries "$array_name")
            ;;
        *)
            info "Skipping $category_name"
            ;;
    esac
}

# =============================================================================
# Main
# =============================================================================

main() {
    echo ""
    info "Optional Applications Installer"
    echo ""

    if ! command -v brew &>/dev/null; then
        error "Homebrew is not installed. Please run bootstrap.sh first."
        exit 1
    fi

    local category

    case "$INSTALL_MODE" in
        full)
            for category in "${CATEGORIES[@]}"; do
                install_all_in_category "${category#*|}"
            done
            ;;
        minimal)
            info "Minimal mode - skipping optional applications"
            exit 0
            ;;
        *)
            echo "Apps that Homebrew installed are marked [x]"
            echo ""
            echo "Options:"
            echo "  y/yes    - Install all apps in category"
            echo "  n/no     - Skip category"
            echo "  s/select - Choose specific apps"

            for category in "${CATEGORIES[@]}"; do
                install_category "${category%%|*}" "${category#*|}"
            done
            ;;
    esac

    echo ""
    success "Optional applications installation complete!"
    echo ""
}

main "$@"
