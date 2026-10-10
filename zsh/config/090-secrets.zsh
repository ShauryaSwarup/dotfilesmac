# 090-secrets.zsh — credentials loaded from OUTSIDE the repo (never committed).

[[ -f "$HOME/.secrets/github" ]] && source "$HOME/.secrets/github"
[[ -f "$HOME/.secrets/ai" ]] && source "$HOME/.secrets/ai"

# Claudish API keys (kept out — uncomment when needed)
# [[ -f "$HOME/.secrets/claudish" ]] && source "$HOME/.secrets/claudish"

# opencodex claude-env hook
[ -f "$HOME/.opencodex/claude-env.sh" ] && source "$HOME/.opencodex/claude-env.sh"
