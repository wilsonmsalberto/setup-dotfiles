#!/bin/bash
#
# Git configuration script
#
# Links the Git config files and writes the machine values (name, emails)
# to ~/.gitconfig.local. The tracked config/gitconfig holds all other settings.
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
GIT_LOCAL_CONFIG="$HOME/.gitconfig.local"

# Load environment variables if available
if [[ -f "$SCRIPT_DIR/.env" ]]; then
    # shellcheck source=/dev/null
    source "$SCRIPT_DIR/.env"
fi

# Default values (can be overridden by .env)
GIT_USER_NAME="${GIT_USER_NAME:-Wilson Alberto}"
GIT_USER_EMAIL="${GIT_USER_EMAIL:-}"
GIT_WORK_EMAIL="${GIT_WORK_EMAIL:-}"
GIT_HOME_EMAIL="${GIT_HOME_EMAIL:-wilsonalberto@gmail.com}"

# =============================================================================
# Helper Functions
# =============================================================================

backup_file() {
    local file=$1
    if [[ -e "$file" ]] && [[ ! -L "$file" ]]; then
        mkdir -p "$BACKUP_DIR"
        local filename
        filename=$(basename "$file")
        cp -a "$file" "$BACKUP_DIR/$filename"
        info "Backed up $file to $BACKUP_DIR/$filename"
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

# ~/.gitconfig is a symlink to a tracked file: machine values go to the local file
git_local_config_set() {
    local key=$1
    local value=$2

    if [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] git config --file $GIT_LOCAL_CONFIG $key \"$value\""
        return 0
    fi

    git config --file "$GIT_LOCAL_CONFIG" "$key" "$value"
}

# =============================================================================
# Configuration Functions
# =============================================================================

setup_gitconfig() {
    info "Setting up Git configuration..."

    # Create symlink to gitconfig
    create_symlink "$CONFIG_DIR/gitconfig" "$HOME/.gitconfig"

    # Create symlink to global gitignore
    create_symlink "$CONFIG_DIR/gitignore_global" "$HOME/.gitignore_global"

    # Create symlink to editorconfig
    create_symlink "$CONFIG_DIR/editorconfig" "$HOME/.editorconfig"

    success "Git configuration files linked"
}

configure_git_user() {
    info "Configuring Git user in $GIT_LOCAL_CONFIG..."

    # Determine which email to use
    local email="$GIT_USER_EMAIL"
    if [[ -z "$email" ]]; then
        if [[ "$DRY_RUN" == true ]]; then
            info "[DRY-RUN] Would prompt for email selection"
            email="$GIT_HOME_EMAIL"
        else
            echo ""
            echo "Which email would you like to use as default on this computer?"
            echo "  1) Home: $GIT_HOME_EMAIL"
            if [[ -n "$GIT_WORK_EMAIL" ]]; then
                echo "  2) Work: $GIT_WORK_EMAIL"
            fi
            echo "  3) Enter a different email"
            echo ""

            read -r -p "Select [1/2/3]: " choice
            case $choice in
                2) email="${GIT_WORK_EMAIL:-$GIT_HOME_EMAIL}" ;;
                3) read -r -p "Enter email: " email ;;
                *) email="$GIT_HOME_EMAIL" ;;
            esac
        fi
    fi

    git_local_config_set "user.name" "$GIT_USER_NAME"
    git_local_config_set "user.email" "$email"

    if [[ -n "$GIT_WORK_EMAIL" ]]; then
        git_local_config_set "user.workEmail" "$GIT_WORK_EMAIL"
    fi

    success "Git user configured: $GIT_USER_NAME <$email>"
}

# =============================================================================
# Main
# =============================================================================

main() {
    echo ""
    info "Setting up Git configuration..."
    echo ""

    # Check for git
    if ! command -v git >/dev/null 2>&1; then
        error "Git is not installed. Please run brew.sh first."
        exit 1
    fi

    # Setup steps
    setup_gitconfig
    configure_git_user

    echo ""
    success "Git configuration complete!"
    echo ""
    info "You can switch between work and home Git users with:"
    info "  git workuser   # Switch to the email in user.workEmail"
    info "  git homeuser   # Switch to home email"
    info "  git user       # Show current email"
    echo ""
}

main "$@"
