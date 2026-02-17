# macSetUp

Ansible playbook for setting up macOS from scratch. Supports both Apple Silicon and Intel Macs.

## Quick Start

On a fresh Mac, clone the repo and run:

```bash
git clone https://github.com/<your-username>/macSetUp.git
cd macSetUp
./bootstrap.sh
```

`bootstrap.sh` will install Xcode CLI Tools, Homebrew, Ansible, and run the playbook automatically.

## Manual Run

If Ansible is already installed:

```bash
ansible-playbook local.yml -K
```

## Run a Specific Role

Each role has a tag. Run only what you need:

```bash
# Only install apps
ansible-playbook local.yml -K --tags apps

# Only configure shell
ansible-playbook local.yml -K --tags shell

# Multiple tags
ansible-playbook local.yml -K --tags "apps,cli_tools"
```

Available tags: `homebrew`, `system`, `apps`, `cli_tools`, `golang`, `python`, `tmux`, `shell`.

## Dry Run

Preview changes without applying:

```bash
ansible-playbook local.yml -K --check --diff
```

## Project Structure

```
macSetUp/
├── bootstrap.sh              # Initial setup script
├── ansible.cfg               # Ansible configuration
├── hosts                     # Inventory (localhost)
├── local.yml                 # Main playbook
├── group_vars/
│   └── local.yml             # Shared variables (homebrew_prefix, paths)
└── roles/
    ├── homebrew/             # Homebrew update
    ├── system/               # Xcode, Rosetta 2, macOS preferences
    ├── apps/                 # Desktop applications (brew cask)
    ├── cli_tools/            # CLI tools and formulae (brew)
    ├── golang/               # Go language + toolchain
    ├── python/               # Python + pyenv + uv
    ├── tmux/                 # Tmux + plugin manager + config
    └── shell/                # Zsh + Zinit + Powerlevel10k
```

## Roles

### homebrew

Updates Homebrew.

### system

- Installs Xcode Command Line Tools
- Installs Rosetta 2 on Apple Silicon
- Configures macOS defaults:
  - Screenshots saved to `~/Desktop/Screenshots`
  - Finder: show hidden files, path bar, full POSIX path in title
  - Dock: fast autohide animation
  - Keyboard: key repeat enabled (no accent popup), fast repeat rate
  - Autocorrect disabled

### apps

Installs desktop applications via `brew cask`. Edit `roles/apps/defaults/main.yml` to customize.

| Category | Apps |
|----------|------|
| Dev | Arc, Cursor, Docker, JetBrains Toolbox, iTerm2, Postman, VS Code, Warp, Zed |
| Productivity | Obsidian, Raycast, OmniFocus, Dash, MindNode |
| Communication | Telegram, WhatsApp, Mattermost, Zoom |
| Utils | Bitwarden, Caffeine, Keka, The Unarchiver, OnyX, balenaEtcher, ForkLift, Marta |
| Media | IINA, HandBrake, VLC, Pixelmator, Upscayl |
| Cloud | Yandex Disk |
| VPN | AmneziaVPN |
| Other | Microsoft Office, KeyKey, Termius, Folx, BlueStacks, Minecraft |
| Fonts | Hack Nerd Font, Fira Code |

### cli_tools

Installs CLI tools via `brew`. Edit `roles/cli_tools/defaults/main.yml` to customize.

| Category | Packages |
|----------|----------|
| General | ack, autoenv, fzf, htop, ripgrep, screen, wget, jq, yq, tree, telnet, ssh-copy-id, pwgen, httpie, nushell, gh |
| Networking | curl, nmap, netcat, socat, mtr, dnsmasq, tinyproxy, wireshark, tcpdump, wireguard-tools |
| Media | ffmpeg, imagemagick |
| Security | gnupg, trivy, pre-commit |
| Build | cmake, ninja, make, automake |
| Editors | neovim, vim |
| VCS | git, git-extras |
| Runtime | node |
| Containers & K8s | podman-compose, helm, kubernetes-cli, kustomize, skaffold, kind, k9s, minikube |

### golang

Installs Go, golangci-lint, govulncheck, gci, vgo, and Go standard toolchain (`golang.org/x/tools`).

### python

Installs Python 3.11, 3.9, PyPy, pyenv, and uv.

### tmux

Installs tmux, deploys `~/.tmux.conf` (Solarized light theme, vim bindings, mouse support), and installs TPM with plugins (resurrect, continuum, yank, copycat).

### shell

Installs Zsh, sets it as default shell, deploys `~/.zshrc` via Jinja2 template, and installs Zinit plugin manager with:
- zsh-autosuggestions
- fast-syntax-highlighting
- zsh-completions
- oh-my-zsh git plugin
- Powerlevel10k prompt

## Customization

All packages are defined in `defaults/main.yml` inside each role. To add or remove a package, edit the relevant file:

```bash
# Add a new app
vim roles/apps/defaults/main.yml     # add to apps_dev, apps_utils, etc.

# Add a CLI tool
vim roles/cli_tools/defaults/main.yml  # add to cli_general, cli_networking, etc.

# Change macOS settings
vim roles/system/defaults/main.yml   # add/modify macos_defaults list

# Change shell config
vim roles/shell/templates/zshrc.j2   # edit zsh configuration
```

Then re-run the playbook:

```bash
ansible-playbook local.yml -K --tags <role>
```

## Requirements

- macOS 12+ (Monterey or later)
- Apple Silicon or Intel Mac
- Internet connection
