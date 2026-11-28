#!/bin/sh

echo "Setting up George's Mac..."

DOTFILES="$HOME/.dotfiles"

# Install CLI tools from the Brewfile
brew bundle --file="$DOTFILES/Brewfile"

# Symlink a dotfile into place, backing up any existing real file first
link() {
  src="$1"
  dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.backup"
    echo "Backed up $dest to $dest.backup"
  fi
  ln -sf "$src" "$dest"
}

link "$DOTFILES/.zshrc" "$HOME/.zshrc"
link "$DOTFILES/.zprofile" "$HOME/.zprofile"
link "$DOTFILES/starship.toml" "$HOME/.config/starship.toml"

# Git
git config --global core.editor 'nano'
git config --global core.excludesFile "$DOTFILES/.gitignore_global"

# Sign commits and tags with SSH key
git config --global gpg.format ssh
git config --global user.signingkey "$HOME/.ssh/id_ed25519_signing.pub"
git config --global commit.gpgsign true
git config --global tag.gpgsign true

echo "Finished! Open a new terminal tab to load the new config."
