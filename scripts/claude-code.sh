#!/bin/bash
#
# Claude Code configuration script
#
# Sets up Claude Code with:
# - Global tier (CLAUDE.md, hooks, rules, reference, agents, skills) as symlinks
# - ~/.claude/settings.json from a template, only when the file does not exist
# - Playground tier template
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

CLAUDE_CONFIG_DIR="$CONFIG_DIR/claude-code"
GLOBAL_SOURCE="$CLAUDE_CONFIG_DIR/global"
CLAUDE_HOME="$HOME/.claude"
GLOBAL_FOLDERS="hooks rules reference agents skills"

# =============================================================================
# Helper Functions
# =============================================================================

# Keeps the path below $HOME: three tiers have a file named settings.json
backup_path() {
    local path=$1
    local destination="$BACKUP_DIR/${path#"$HOME"/}"

    mkdir -p "$(dirname "$destination")"
    if [[ -d "$path" ]]; then
        mv "$path" "$destination"
        info "Moved folder $path to $destination"
    else
        cp -a "$path" "$destination"
        info "Backed up $path to $destination"
    fi
}

create_symlink() {
    local source=$1
    local target=$2

    if [[ ! -e "$source" ]]; then
        warning "Source not found, skipping: $source"
        return 0
    fi

    if [[ -L "$target" ]] && [[ "$(readlink "$target")" == "$source" ]]; then
        return 0
    fi

    if [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] Would symlink $source -> $target"
        return 0
    fi

    if [[ -e "$target" ]] && [[ ! -L "$target" ]]; then
        backup_path "$target"
    fi

    mkdir -p "$(dirname "$target")"
    ln -sfn "$source" "$target"
    info "Created symlink: $target -> $source"
}

# Links each file or folder of a source folder into a target folder
link_each() {
    local source_dir=$1
    local target_dir=$2
    local entry

    [[ -d "$source_dir" ]] || return 0

    for entry in "$source_dir"/*; do
        [[ -e "$entry" ]] || continue
        create_symlink "$entry" "$target_dir/$(basename "$entry")"
    done
}

# Removes symlinks that point to a file this repository no longer has
remove_stale_links() {
    local dir=$1
    local link

    [[ -d "$dir" ]] || return 0

    for link in "$dir"/* "$dir"/.mcp.json; do
        [[ -L "$link" ]] || continue
        [[ -e "$link" ]] && continue
        [[ "$(readlink "$link")" == "$SCRIPT_DIR/"* ]] || continue

        if [[ "$DRY_RUN" == true ]]; then
            info "[DRY-RUN] Would remove stale symlink: $link"
        else
            rm "$link"
            info "Removed stale symlink: $link"
        fi
    done
}

# Never replaces a settings file: Claude Code and the user change it
template_settings() {
    local source=$1
    local destination=$2

    if [[ ! -f "$source" ]]; then
        warning "Template not found: $source"
        return 0
    fi

    if [[ -e "$destination" ]]; then
        info "Kept existing settings: $destination"
        return 0
    fi

    if [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] Would template $source -> $destination"
        return 0
    fi

    mkdir -p "$(dirname "$destination")"

    local content
    content=$(<"$source")
    content="${content//\{\{HOME\}\}/$HOME}"
    printf '%s\n' "$content" > "$destination"
    info "Templated settings: $destination"
}

# =============================================================================
# Claude Code Functions
# =============================================================================

check_claude_installed() {
    info "Checking for Claude Code CLI..."

    if command -v claude &>/dev/null; then
        success "Claude Code CLI found: $(command -v claude)"
        return 0
    else
        warning "Claude Code CLI not found"
        info "Install with: curl -fsSL https://claude.ai/install.sh | bash"
        info "Or visit: https://code.claude.com/docs/en/setup"
        return 1
    fi
}

setup_global_tier() {
    info "Setting up global Claude Code configuration..."

    if [[ "$DRY_RUN" != true ]]; then
        mkdir -p "$CLAUDE_HOME"
    fi

    create_symlink "$GLOBAL_SOURCE/CLAUDE.md" "$CLAUDE_HOME/CLAUDE.md"
    template_settings "$GLOBAL_SOURCE/settings.json.template" "$CLAUDE_HOME/settings.json"

    # CLAUDE.md imports this file: it holds the notes of one computer
    if [[ ! -e "$CLAUDE_HOME/personal-tools.md" ]] && [[ "$DRY_RUN" != true ]]; then
        printf '# Personal Tooling Notes\n' > "$CLAUDE_HOME/personal-tools.md"
        info "Created: $CLAUDE_HOME/personal-tools.md"
    fi

    local folder
    for folder in $GLOBAL_FOLDERS; do
        link_each "$GLOBAL_SOURCE/$folder" "$CLAUDE_HOME/$folder"
        remove_stale_links "$CLAUDE_HOME/$folder"
    done
    remove_stale_links "$CLAUDE_HOME"

    success "Global Claude Code configuration set up"
}

setup_playground_tier() {
    info "Setting up Playground tier Claude Code configuration..."

    # Skip if ~/Playground/ directory doesn't exist
    if [[ ! -d "$HOME/Playground" ]]; then
        info "$HOME/Playground directory not found, skipping Playground tier setup"
        return 0
    fi

    local playground_source="$CLAUDE_CONFIG_DIR/playground"

    template_settings "$playground_source/settings.json.template" "$HOME/Playground/.claude/settings.json"

    if [[ -e "$HOME/Playground/CLAUDE.md" ]]; then
        info "Kept existing file: $HOME/Playground/CLAUDE.md"
    elif [[ "$DRY_RUN" == true ]]; then
        info "[DRY-RUN] Would copy $playground_source/CLAUDE.md -> $HOME/Playground/CLAUDE.md"
    elif [[ -f "$playground_source/CLAUDE.md" ]]; then
        cp "$playground_source/CLAUDE.md" "$HOME/Playground/CLAUDE.md"
        info "Copied: $HOME/Playground/CLAUDE.md"
    fi

    success "Playground tier configuration set up"
}

# =============================================================================
# Main
# =============================================================================

main() {
    echo ""
    info "Setting up Claude Code configuration..."
    echo ""

    # Check if config directory exists
    if [[ ! -d "$CLAUDE_CONFIG_DIR" ]]; then
        error "Claude Code config directory not found: $CLAUDE_CONFIG_DIR"
        exit 1
    fi

    # Check if Claude CLI is installed (warn but don't abort)
    if ! check_claude_installed; then
        warning "Continuing without Claude CLI — config files will still be deployed"
    fi

    setup_global_tier
    setup_playground_tier

    echo ""
    success "Claude Code configuration complete!"
    echo ""
    info "Global config deployed to: ~/.claude/"
    info "Playground tier deployed to: ~/Playground/.claude/"
    echo ""
}

main "$@"
