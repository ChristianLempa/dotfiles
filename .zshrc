bindkey -e

[[ -f ~/.zsh/secrets.zsh ]] && source ~/.zsh/secrets.zsh
[[ -f ~/.zsh/aliases.zsh ]] && source ~/.zsh/aliases.zsh
[[ -f ~/.zsh/functions.zsh ]] && source ~/.zsh/functions.zsh
# [[ -f ~/.zsh/starship.zsh ]] && source ~/.zsh/starship.zsh
[[ -f ~/.zsh/nvm.zsh ]] && source ~/.zsh/nvm.zsh
[[ -f ~/.zsh/wsl2fix.zsh ]] && source ~/.zsh/wsl2fix.zsh
[[ -f ~/.zsh/goto.zsh ]] && source ~/.zsh/goto.zsh

# Auto-Complete & Auto-Suggestions plugin
source $HOMEBREW_PREFIX/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Load Starship
eval "$(starship init zsh)"

# Load Direnv
eval "$(direnv hook zsh)"

# Load zen-alias only for the trusted OEM Portal checkout.
if [[ -r "$HOME/.local/share/zsh/plugins/zen-alias/zen-alias.plugin.zsh" ]]; then
    () {
        local original_cd="${functions[cd]-}"
        source "$HOME/.local/share/zsh/plugins/zen-alias/zen-alias.plugin.zsh"
        unfunction cd
        [[ -n "$original_cd" ]] && functions[cd]="$original_cd"
    }

    _oemie_dev_start() { docker compose -f dev.compose.yaml up --remove-orphans "$@"; }
    _oemie_dev_stop() { docker compose -f dev.compose.yaml down "$@"; }
    _oemie_report() { python3 "$HOME/.agents/skills/jira/oemie-report.py" "$@"; }

    _oemie_zen_aliases() {
        local project="$HOME/Projects/sophos-internal/esg.oem.portal"
        if [[ "$PWD" == "$project" && -f .aliases && -O .aliases && ! -L .aliases ]]; then
            zen_alias >/dev/null
            _oemie_aliases_loaded=1
        elif [[ -n "${_oemie_aliases_loaded-}" ]]; then
            unalias oemie-report dev-start dev-stop 2>/dev/null
            unset _oemie_aliases_loaded
        fi
    }

    autoload -Uz add-zsh-hook
    add-zsh-hook chpwd _oemie_zen_aliases
    _oemie_zen_aliases
fi

# Load zoxide
eval "$(zoxide init zsh)"

# kubectl krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# Go binaries
export PATH="$HOME/go/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/xcad/.lmstudio/bin"
# End of LM Studio CLI section

export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# Fixes SSH Remote issues with ghosttty
if [[ -n "$SSH_CONNECTION" ]]; then
    export TERM=xterm-256color
fi
export PATH="$(brew --prefix)/opt/curl/bin:$PATH"

# Added by git-ai installer on Sat May  2 11:49:19 CEST 2026
export PATH="/Users/xcad/.git-ai/bin:$PATH"

# cubic
export PATH="/Users/xcad/.cubic/bin":$PATH

export PATH="/Users/xcad/.local/share/modelcode:$PATH"

# Add local user bin to PATH
export PATH="$HOME/.local/bin:$PATH"

. "$HOME/.atuin/bin/env"

eval "$(atuin init zsh)"

# Added by cua-driver-rs installer — see https://github.com/trycua/cua
export PATH="/Users/xcad/.local/bin:$PATH"


# Pi Jev Auto Model Route
export PI_JEV_AUTO=1

# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end
