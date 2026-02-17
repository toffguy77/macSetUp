#!/bin/bash
set -e

# Xcode CLI Tools
xcode-select -p &>/dev/null || { echo "Installing Xcode CLI Tools..."; xcode-select --install; }

# Homebrew
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(brew shellenv 2>/dev/null || /opt/homebrew/bin/brew shellenv)"

# Ansible
command -v ansible &>/dev/null || brew install ansible
ansible-galaxy collection install community.general --force

# Run playbook
ansible-playbook local.yml -K
