-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.mapleader = " "

-- Only run Prettier in projects that have a Prettier config, so it can't restyle other teams' code.
vim.g.lazyvim_prettier_needs_config = true

-- One picker everywhere. Without this, LazyVim falls back to fzf-lua for older installs.
vim.g.lazyvim_picker = "snacks"

-- Messages/cmdline UI. true: Neovim 0.12's built-in ui2 (experimental). false: noice.nvim.
-- Change it, then restart Neovim (ZR).
vim.g.ui2 = true
if vim.g.ui2 then
  -- With cmdheight=0, short messages pop up in a corner window instead of the hidden cmdline.
  require("vim._core.ui2").enable({ msg = { targets = "msg" } })
end

vim.opt.number = true

vim.opt.title = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.backup = false
vim.opt.showcmd = true
vim.opt.cmdheight = 0
vim.opt.laststatus = 0
vim.opt.expandtab = true
vim.opt.scrolloff = 10
-- Wait at most 10ms for a terminal key code to finish. 0 can split arrow/Alt keys over ssh or herdr --remote.
vim.opt.ttimeoutlen = 10
-- Buffers use resolved paths, but $PWD keeps the shell's symlinked one (e.g. ~/code -> /Volumes/code).
-- Tools that trust $PWD then disagree with Neovim: `go test` says "directory outside main module".
vim.env.PWD = vim.uv.cwd()
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smarttab = true
vim.opt.breakindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "cursor"

-- Custom undodir keeps existing undo history (LazyVim already sets undofile/undolevels).
vim.opt.undodir = vim.fn.stdpath("cache") .. "/undo"

-- ensure undo directory exists
local undodir = vim.fn.stdpath("cache") .. "/undo"
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end

-- Add asterisks in block comments
vim.opt.formatoptions:append({ "r" })
