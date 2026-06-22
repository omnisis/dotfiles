export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

# Prevent Python venv from polluting the prompt
export VIRTUAL_ENV_DISABLE_PROMPT=1

FUNCNEST=200

eval "$(starship init zsh)"
