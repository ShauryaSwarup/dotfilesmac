# dotfilesmac

My macOS dotfiles — nvim, zsh, git. Structured as a symlink farm: the repo is
the source of truth, `$HOME` symlinks into it.

**Never commit secrets.** API keys stay in `~/.secrets/` (not a repo).

## Layout

```
~/.config/dotfilesmac/          ← this repo
├── zsh/
│   ├── zshrc                   # entry point →  ~/.zshrc
│   ├── zshenv                  # minimal PATH    →  ~/.zshenv
│   ├── zprofile                # login shells    →  ~/.zprofile
│   └── config/                 # numbered modules, sourced in order
│       ├── 010-omz.zsh         # Oh My Zsh, p10k theme, plugins
│       ├── 020-environment.zsh # EDITOR, pi/opencode env exports
│       ├── 030-path.zsh        # THE one PATH block (deduped via typeset -U)
│       ├── 040-history.zsh     # HISTFILE + setopts
│       ├── 050-keybindings.zsh # vi-mode, word traversal
│       ├── 060-aliases.zsh     # cd→z, bat, lazygit, dbeaver…
│       ├── 070-completions.zsh # fzf-tab + zstyle tuning
│       ├── 080-tools.zsh       # zoxide, direnv, nvm, tfenv, bun, ng/scarb
│       ├── 090-secrets.zsh     # sources ~/.secrets/{github,ai} (never in git)
│       └── 100-hooks.zsh       # ghostty window-size on exit
├── git/
│   ├── gitconfig               # → ~/.gitconfig
│   ├── gitconfig-ss            # → ~/.gitconfig-ss (ss-worktree identity)
│   └── hooks/                  # → ~/.git-hooks (post-checkout identity switch)
├── tmux/tmux.conf              # → ~/.tmux.conf (TPM + catppuccin)
├── p10k/p10k.zsh               # → ~/.p10k.zsh
├── nvim/                       # → ~/.config/nvim (neovim config)
├── clangd/                     # → ~/.config/clangd (+ ~/.clangd stub header)
└── .backup/                    # gitignored pre-reorganize snapshots
```

## Install on a fresh Mac

```bash
git clone git@github.com:ShauryaSwarup/dotfilesmac.git ~/.config/dotfilesmac
cd ~/.config/dotfilesmac
ln -sfn "$PWD/zsh/zshrc"        ~/.zshrc
ln -sfn "$PWD/zsh/zshenv"       ~/.zshenv
ln -sfn "$PWD/zsh/zprofile"     ~/.zprofile
ln -sfn "$PWD/p10k/p10k.zsh"    ~/.p10k.zsh
ln -sfn "$PWD/git/gitconfig"    ~/.gitconfig
ln -sfn "$PWD/git/gitconfig-ss" ~/.gitconfig-ss
ln -sfn "$PWD/git/hooks"        ~/.git-hooks
ln -sfn "$PWD/tmux/tmux.conf"   ~/.tmux.conf
ln -sfn "$PWD/nvim"   ~/.config/nvim
ln -sfn "$PWD/clangd" ~/.config/clangd
ln -sfn "$PWD/.clangd" ~/.clangd
```

First boot needs the external bits: Oh My Zsh + powerlevel10k + the three
custom plugins (fzf-tab, zsh-autosuggestions, zsh-syntax-highlighting),
fzf, zoxide, direnv, nvm, tfenv, bat, lazygit, and `~/.secrets/{github,ai}`.

## Pi coding-agent config

Lives in a separate repo: [`ShauryaSwarup/pi-config`](https://github.com/ShauryaSwarup/pi-config)
— checked out directly at `~/.pi` (agents, extensions, skills, prompts,
settings, gitignored secrets/credentials).
