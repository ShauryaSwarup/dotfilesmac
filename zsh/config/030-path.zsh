# 030-path.zsh — the single source of truth for PATH additions.
# $HOME/.local/bin + Docker Desktop live in ~/.zshenv (non-interactive shells too).

typeset -U path PATH  # auto-dedupe everything below

path=(
  /opt/homebrew/opt/gcc/bin
  /opt/homebrew/opt/openjdk@21/bin
  /opt/homebrew/opt/ruby/bin
  $path
)

# language CLIs / cargo / user tools
[[ -d "$HOME/.cargo/bin" ]] && path+=("$HOME/.cargo/bin")

# agent / editor CLIs (machine-specific, guarded)
[[ -d "$HOME/.opencode/bin" ]] && path+=("$HOME/.opencode/bin")
[[ -d "$HOME/.bun/bin" ]] && path+=("$HOME/.bun/bin")
[[ -d "$HOME/.kilo/bin" ]] && path+=("$HOME/.kilo/bin")
[[ -d "$HOME/.antigravity/antigravity/bin" ]] && path+=("$HOME/.antigravity/antigravity/bin")
[[ -d "$HOME/.antigravity-ide/antigravity-ide/bin" ]] && path+=("$HOME/.antigravity-ide/antigravity-ide/bin")

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
[[ -d "$PNPM_HOME" ]] && path+=("$PNPM_HOME")

# asdf shims (no-op when asdf is absent)
path+=("${ASDF_DATA_DIR:-$HOME/.asdf}/shims")

# Java (needs the openjdk path above)
export JAVA_HOME="/opt/homebrew/opt/openjdk@21"
export CPPFLAGS="-I/opt/homebrew/opt/openjdk@21/include"
