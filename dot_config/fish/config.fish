# Migrated from ~/.zshenv, ~/.zprofile, and ~/.zshrc

/opt/homebrew/bin/brew shellenv fish | source

set -gx HOMEBREW_NO_ENV_HINTS 1
set -gx BAT_THEME OneHalfDark
set -gx PNPM_HOME "$HOME/Library/pnpm"
set -gx BUN_INSTALL "$HOME/.bun"

fish_add_path -P "$HOME/.cargo/bin"
fish_add_path -P -a "$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
fish_add_path -P "$PNPM_HOME/bin"
fish_add_path -P "$BUN_INSTALL/bin"
fish_add_path -P -a "$HOME/.spicetify"
fish_add_path -P "$HOME/.local/bin"

# Defines PATH plus the `vp` wrapper and its completions
source "$HOME/.config/vite-plus/env.fish"

# Fish has no named directories (zsh `hash -d`); use `cd $hyperion_themes`
set -g hyperion_themes "$HOME/Library/Application Support/com.hyperion.chat/themes"

if status is-interactive
    alias cat bat
    alias ls "eza --icons=auto"

    abbr -a lg lazygit
    abbr -a nv nvim
    abbr -a bubc "brew upgrade && brew cleanup"
    abbr -a clr clear
    abbr -a src "source ~/.config/fish/config.fish"

    starship init fish | source
    atuin init fish | source
    zoxide init --cmd cd fish | source
    # Sourced after atuin so Ctrl-R stays fzf history and Up stays atuin, matching zsh
    fzf --fish | source
end
