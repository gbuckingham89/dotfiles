# George's Dotfiles

Inspired by [driesvints/dotfiles](https://github.com/driesvints/dotfiles).

Plain zsh with [Starship](https://starship.rs) for the prompt, plus autosuggestions and syntax highlighting from Homebrew.

## Usage

- Update macOS to the latest version with the App Store
- Install macOS Command Line Tools by running `xcode-select --install`
- Install [Homebrew](https://brew.sh)
- Set up SSH keys, and add this to `~/.ssh/config` so macOS remembers them:

  ```
  Host *
    AddKeysToAgent yes
    UseKeychain yes
    IdentityFile ~/.ssh/id_ed25519
  ```

- Set Git name and email (`git config --global user.name` / `user.email`)
- Add the SSH key to GitHub as a **Signing Key** (Settings → SSH and GPG keys)
- Clone this repo to `~/.dotfiles`
- Run `sh setup.sh` (installs the Brewfile, symlinks `.zshrc`, `.zprofile` and `starship.toml`, and configures Git and commit signing)
- Open a new terminal tab

## Files

- `.zshrc`: shell settings, history, completions, plugins and prompt
- `.zprofile`: Homebrew environment
- `*.zsh`: loaded automatically by `.zshrc` (aliases, Herd, PATH)
- `starship.toml`: prompt config
- `Brewfile`: CLI tools installed by `setup.sh`
