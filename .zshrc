# Path to your dotfiles.
export DOTFILES=$HOME/.dotfiles

# Language & editor
export LANG=en_GB.UTF-8
export EDITOR='nano'

# History
HISTFILE=$HOME/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history       # save timestamps with each command
setopt hist_expire_dups_first # trim duplicates first when history is full
setopt hist_ignore_dups       # don't save the same command twice in a row
setopt hist_ignore_space      # commands starting with a space aren't saved
setopt hist_verify            # show !! expansions before running them
setopt share_history          # share history between open tabs

# Directories
setopt auto_cd                # type a folder name to cd into it
setopt auto_pushd pushd_ignore_dups

# Completions
if [[ -n $HOMEBREW_PREFIX ]]; then
  FPATH="$HOMEBREW_PREFIX/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'  # case-insensitive
zstyle ':completion:*' menu select

# Up/down arrows search history using what you've typed so far
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# Load the rest of the dotfiles (aliases,, path)
for file in $DOTFILES/*.zsh; do
  source "$file"
done

# Plugins (installed via the Brewfile)
[[ -f $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -f $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Prompt
eval "$(starship init zsh)"
export PATH="$HOME/.local/bin:$PATH"

# Lerd
export PATH="/Users/george/.local/share/lerd/bin:$PATH"

# Lerd completions
fpath=(/Users/george/.local/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit
