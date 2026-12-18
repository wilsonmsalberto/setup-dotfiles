# macOS Setup Dotfiles

Automated setup for a new macOS machine, optimized for Frontend Engineering (React, TypeScript, Next.js).

## Quick Start

Run this single command on a fresh macOS installation:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/wilsonmsalberto/setup-dotfiles/main/bootstrap.sh)"
```

Then follow the on-screen instructions.

## What's Included

### CLI Tools
- **git**, **gh**, **glab** - Version control, GitHub CLI and GitLab CLI
- **nano** - Text editor
- **git-delta** - Git diffs with syntax highlighting
- **eza**, **bat**, **ripgrep**, **fd** - Replacements for `ls`, `cat`, `grep` and `find`
- **zoxide** - Smarter `cd` command
- **fzf** - Fuzzy finder
- **fnm**, **pnpm**, **uv** - Node.js versions, Node.js packages and Python packages

### Shell
- **Zsh** with Powerlevel10k theme
- **zsh-snap** plugin manager
- Plugins: autosuggestions, syntax-highlighting, history-substring-search
- Custom functions for common tasks

### Applications
- **iTerm2** - Terminal emulator
- **MesloLGS NF** - Nerd Font for terminal
- **Visual Studio Code** - Editor, with settings, keybindings and extensions
- **Bartender 7**, **Raycast**, **Rectangle**, **Espanso**, **MeetingBar**, **Caffeine**, **noTunes** - Menu bar and productivity utilities
- Quick Look extensions (QLMarkdown, Syntax Highlight)

### Editor

VS Code is the editor. Claude Code is the only AI tool in the editor.
The settings disable the built-in AI features of VS Code (`chat.disableAIFeatures`).
The `Brewfile` holds the list of extensions as `vscode "publisher.name"` lines.

### Claude Code

The repository holds the global tier of the Claude Code configuration.
The tier has `CLAUDE.md`, hooks, rules, reference files, agents and skills.
`scripts/claude-code.sh` makes one symlink in `~/.claude/` for each of these items.
The configuration tells Claude Code to write in Simple English (ASD-STE100).

The script does not replace these files, because they belong to one computer:

- `~/.claude/settings.json`: if the file does not exist, the script creates it from a template.
- `~/.claude/personal-tools.md`: `CLAUDE.md` imports this file. Put the notes about one computer in it.

Install Claude Code with the native installer. This installer keeps Claude Code up to date.

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Two skills come from the `skills` tool, not from this repository:

```bash
npx skills add vercel-labs/skills --skill find-skills -g -a claude-code -y
npx skills add firecrawl/cli --skill firecrawl -g -a claude-code -y
```

### Optional Apps (interactive installation)

`./scripts/apps.sh` shows each category and asks before it installs an app.

- Development: Docker Desktop, Bruno, Postman, TablePlus, Android Studio
- Browsers: Google Chrome, Firefox
- Communication: Slack, Zoom, Discord
- Productivity: 1Password, Claude, Figma, Framer, Notion, Obsidian, Anytype
- Media: VLC, Spotify
- Utilities: The Unarchiver, SwiftBar, Proton Drive, Logi Options+

## Prerequisites

- macOS 26 or later (Apple Silicon recommended). The two computers of the author run macOS 27.
- Admin access for the initial installation
- Internet connection

Bartender 7 needs macOS 26 or later. On an older macOS, remove the `bartender` line from the `Brewfile`.

## Installation

### Option 1: Full Bootstrap (Recommended)

For a completely fresh machine:

```bash
# Download and run bootstrap script
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/wilsonmsalberto/setup-dotfiles/main/bootstrap.sh)"

# Navigate to dotfiles directory
cd ~/.dotfiles

# Run the setup wizard (configures your preferences)
./setup.sh

# Or run installation directly
./install.sh
```

### Option 2: Clone and Install

If you already have Git and Homebrew:

```bash
git clone https://github.com/wilsonmsalberto/setup-dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./setup.sh    # Configure your preferences
./install.sh  # Run installation
```

### Installation Modes

```bash
# Interactive mode (default) - asks before each category, installs the Brewfile
./install.sh

# Minimal mode - a short list of CLI tools, not the Brewfile
./install.sh --minimal

# Full mode - the Brewfile and all optional apps, with no questions
./install.sh --full

# Preview changes without applying
./install.sh --dry-run

# Verbose output for debugging
./install.sh --verbose
```

The scripts replace your dotfiles with symlinks to this repository.
Each script copies the old file to `~/.dotfiles_backup/<date>/` before it makes the symlink.

## Post-Installation

### Manual Steps

These cannot be automated and require manual intervention:

1. **Restart Terminal**
   ```bash
   source ~/.zshrc
   # Or just open a new terminal window
   ```

2. **Configure Powerlevel10k** (if not auto-configured)
   ```bash
   p10k configure
   ```

3. **Set iTerm2 Font**
   - Open iTerm2 → Preferences (Cmd+,)
   - Go to Profiles → Text
   - Set Font to "MesloLGS NF"

4. **Set up SSH Keys**
   ```bash
   ./scripts/ssh.sh
   ```
   Follow prompts to generate keys for GitHub/GitLab.

5. **Sign into Services** (as needed)
   - App Store
   - Claude Code: open the Claude panel in VS Code and sign in
   - 1Password, Slack and the other apps

6. **Add Your Secrets**

   Put API keys and tokens in `~/.zshrc.local`. This repository does not track that file.
   ```bash
   # ~/.zshrc.local
   export SOME_API_KEY="value"
   ```
   CAUTION: Do not put a secret in `config/zshrc`. This repository is public.

7. **Copy the Bartender Layout** (second computer only)
   - On the first computer, open Bartender → Settings → Advanced and export the configuration.
   - On the second computer, import that file in the same screen.

### Verification

Run the test script to verify installation:

```bash
./test.sh
```

## Directory Structure

```
setup-dotfiles/
├── README.md                    # This file
├── bootstrap.sh                 # Initial bootstrap script
├── setup.sh                     # Setup wizard for configuration
├── install.sh                   # Main installation script
├── uninstall.sh                 # Revert changes
├── update.sh                    # Update dotfiles
├── test.sh                      # Verification script
├── Brewfile                     # Homebrew packages and VS Code extensions
├── .env.example                 # Environment variables template
├── lib/
│   └── common.sh                # Shared functions library
├── scripts/
│   ├── brew.sh                  # Homebrew installation
│   ├── macos.sh                 # macOS defaults
│   ├── shell.sh                 # Zsh configuration
│   ├── git.sh                   # Git setup
│   ├── ssh.sh                   # SSH key helper
│   ├── node.sh                  # Node.js setup
│   ├── iterm2.sh                # iTerm2 profile
│   ├── vscode.sh                # VS Code settings and extensions
│   ├── claude-code.sh           # Claude Code configuration
│   ├── extras.sh                # GitHub CLI configuration
│   └── apps.sh                  # Optional apps
└── config/
    ├── zshrc                    # Zsh configuration
    ├── zsh-functions            # Custom shell functions
    ├── zprofile                 # Login shell config
    ├── p10k.zsh                 # Powerlevel10k theme
    ├── gitconfig                # Git configuration
    ├── gitignore_global         # Global gitignore
    ├── editorconfig             # Editor settings
    ├── vscode/                  # VS Code settings and keybindings
    ├── claude-code/             # Claude Code configuration (global and playground tiers)
    ├── iterm2/                  # iTerm2 dynamic profile
    └── gh/                      # GitHub CLI configuration
```

## Customization

### Using the Setup Wizard

The setup wizard (`./setup.sh`) will prompt you for:

- Git user name
- Git email (personal)
- Git email (work, optional)

It creates a `.env` file with your settings. You can also run it with defaults:

```bash
./setup.sh --defaults
```

### Environment Variables

The `.env` file supports these variables:

```bash
# Git Configuration
GIT_USER_NAME="Wilson Alberto"
GIT_USER_EMAIL="wilsonalberto@gmail.com"
GIT_WORK_EMAIL=""
GIT_HOME_EMAIL="wilsonalberto@gmail.com"
```

`scripts/git.sh` writes the name and the emails to `~/.gitconfig.local`.
This repository does not track that file, and `config/gitconfig` includes it.
`git workuser` reads the work email from the key `user.workEmail` of that file.

### Adding Homebrew Packages

Edit `Brewfile`:

```ruby
# Add formula
brew "package-name"

# Add cask (GUI app)
cask "app-name"

# Add VS Code extension
vscode "publisher.name"
```

Then run:
```bash
brew bundle --file=Brewfile
```

### Adding Shell Aliases

Edit `config/zshrc` or create `~/.zshrc.local` for machine-specific aliases:

```bash
# ~/.zshrc.local (not tracked in git)
alias myalias="command"
```

### Adding Functions

Edit `config/zsh-functions`:

```bash
myfunction() {
    echo "Hello, $1!"
}
```

## Useful Commands

### Shell Functions

```bash
# Kill process on port
killport 3000

# Flush DNS cache
flushdns

# Switch Git user
git-workuser
git-homeuser

# Create directory and cd into it
mkcd new-project

# Show IP addresses
myip

# Quick HTTP server
serve 8080

# Docker management
docker_info    # Show containers, images, volumes
docker_rmc     # Remove all containers
docker_hr      # Hard reset Docker (destructive!)
```

### Git Aliases

```bash
git st          # status
git lg          # pretty log
git co branch   # checkout
git go branch   # checkout or create branch
git amend       # amend last commit
git upd         # pull all and prune merged branches
git workuser    # switch to the work email (user.workEmail)
git homeuser    # switch to home email
```

### Navigation

```bash
z project      # Jump to frequently used directory (zoxide)
ll             # List with details (eza)
lt             # Tree view (eza)
..             # cd ..
...            # cd ../..
```

## Troubleshooting

### Shell not loading correctly

```bash
# Check for syntax errors
zsh -n ~/.zshrc

# Reload configuration
source ~/.zshrc

# Reset zsh-snap plugins
rm -rf ~/.zsh-plugins
source ~/.zshrc
```

### Homebrew issues

```bash
# Update Homebrew
brew update

# Fix permissions
sudo chown -R $(whoami) $(brew --prefix)/*

# Doctor
brew doctor
```

### Git configuration not applied

```bash
# Re-run git setup
./scripts/git.sh

# Check current config
git config --list --show-origin
```

### Fonts not showing correctly

1. Ensure font is installed: `brew list --cask | grep font`
2. Restart iTerm2
3. Manually set font in iTerm2 preferences

### Quick Look extensions not working

QLMarkdown and Syntax Highlight are app extensions.
macOS loads an extension only after the first start of its app.

1. Open QLMarkdown and Syntax Highlight one time.
2. In System Settings, open the list of Quick Look extensions.
3. Make sure that the two extensions are on.
4. If a preview does not change, run the commands below.

```bash
qlmanage -r
qlmanage -r cache
```

### VS Code shortcut for Claude Code

`Cmd+I` opens the Claude Code panel (`claude-vscode.focus` in `config/vscode/keybindings.json`).
If the shortcut does nothing, make sure that the `anthropic.claude-code` extension is installed:

```bash
code --list-extensions | grep anthropic.claude-code
```

## Updating

```bash
cd ~/.dotfiles
./update.sh            # Pull the repository and apply the symlinks again
./update.sh --brew     # Also update Homebrew and install new Brewfile entries
./update.sh --vscode   # Also apply the VS Code settings and extensions
./update.sh --all      # Everything
```

If `update.sh` finds a file that is not a symlink, it copies the file to `~/.dotfiles_backup/<date>/`.
Then it makes the symlink.
Each run of `update.sh` also applies the Claude Code symlinks.
For a folder in `~/.claude/` that is not a symlink, the script moves the folder to the backup.

Or manually:

```bash
cd ~/.dotfiles
git pull
./install.sh
```

## Keeping Two Computers the Same

The `Brewfile` is the single list of tools, apps and VS Code extensions.
Use these commands on each computer to find the differences.

```bash
cd ~/.dotfiles

# Show what the Brewfile has and this computer does not have
brew bundle check --verbose --file=Brewfile

# Show what this computer has and the Brewfile does not have
brew bundle cleanup --file=Brewfile </dev/null

# Add a VS Code extension to the Brewfile
brew bundle add --vscode publisher.name --file=Brewfile
```

CAUTION: Do not run `brew bundle cleanup` with `--force`, and keep `</dev/null` in the command.
Without `</dev/null`, Homebrew asks a question, and the answer `y` uninstalls everything in the list.

When you add a tool, an app or an extension on one computer:

1. Add it to the `Brewfile`, or change the related file in `config/`.
2. Commit and push the change.
3. On the other computer, run `./update.sh --brew --vscode`.

`brew bundle` adopts an app that you installed by hand, if its version is the same as the Homebrew version.
If the versions are different, update the app first.

### Settings That the Repository Does Not Hold

These settings hold personal data or belong to one computer. Copy them by hand.

- **Bartender, Raycast, Rectangle**: export the settings on one computer. Import the file on the other computer.
- **Espanso**: copy `match/base.yml` from `~/Library/Application Support/espanso/`.
- **Secrets**: put them in `~/.zshrc.local` on each computer.
- **Git name and emails**: `scripts/git.sh` writes them to `~/.gitconfig.local`.
- **Claude Code**: `~/.claude/settings.json`, `~/.claude/personal-tools.md`, the MCP servers and their keys.

## Uninstalling

To revert changes:

```bash
./uninstall.sh
```

This will:
- Restore backed-up files
- Remove symlinks
- Keep Homebrew packages (uninstall manually if needed)
- Keep the folders `~/Screenshots`, `~/Developer` and `~/Work`

## Third-Party Skills

`config/claude-code/global/skills/` holds copies of skills from other authors.
Some copies have local changes. Each folder holds the MIT license of its source.

| Skill | Source |
| --- | --- |
| `ponytail` | [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail) |
| `simple-english` | [AminBlg/SimpleEnglish](https://github.com/AminBlg/SimpleEnglish) |
| `systematic-debugging`, `writing-skills` | [obra/superpowers](https://github.com/obra/superpowers) |

## Credits

Inspired by:
- [Mathias Bynens' dotfiles](https://github.com/mathiasbynens/dotfiles)
- [thoughtbot dotfiles](https://github.com/thoughtbot/dotfiles)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [zsh-snap](https://github.com/marlonrichert/zsh-snap)

## License

MIT License - feel free to use and modify for your own setup.
