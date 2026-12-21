-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Pickers (snacks, already loaded by LazyVim). Files: cwd, dotfiles, follow symlinks, respect .gitignore.
local function find_files()
  Snacks.picker.files({ hidden = true, follow = true, exclude = { "graphify-out" } })
end
vim.keymap.del("n", "<leader><leader>")
keymap.set("n", "<leader><leader>", find_files, { desc = "Find Files (cwd)" })
keymap.set("n", ";f", find_files, { desc = "Find Files (cwd)" })
keymap.set("n", ";s", function()
  Snacks.picker.grep({ exclude = { "graphify-out" } })
end, { desc = "Grep (cwd)" })
keymap.set("n", ";b", function()
  Snacks.picker.buffers()
end, { desc = "Buffers" })
keymap.set("n", ";;", function()
  Snacks.picker.resume()
end, { desc = "Resume last picker" })
keymap.set("n", ";d", function()
  Snacks.picker.diagnostics({ layout = { preset = "ivy", hidden = { "preview" } }, focus = "list" })
end, { desc = "Diagnostics" })
keymap.set("n", ";v", function()
  Snacks.picker.treesitter()
end, { desc = "Treesitter symbols" })
keymap.set("n", "sf", "<cmd>Oil --float<cr>", { desc = "File browser (buffer dir)" })

-- Lazygit float (same as <leader>gg); pressing `e` on a file opens it in this Neovim
keymap.set("n", ";c", function()
  Snacks.lazygit({ cwd = LazyVim.root.git() })
end, { desc = "Lazygit" })

-- Hand context to an agent: "path:line", or "path:start-end" for a visual selection.
local function selected_lines()
  local s, e = vim.fn.line("v"), vim.fn.line(".")
  if not vim.fn.mode():find("[vV\22]") then
    return e, e
  end
  return math.min(s, e), math.max(s, e)
end
local function location(absolute)
  local s, e = selected_lines()
  return vim.fn.expand(absolute and "%:p" or "%:.") .. ":" .. s .. (s == e and "" or "-" .. e)
end
local function copy(text, label)
  vim.fn.setreg("+", text)
  if vim.fn.mode():find("[vV\22]") then
    vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
  end
  vim.notify(label or text, vim.log.levels.INFO, { title = "Copied" })
end
keymap.set({ "n", "x" }, "<leader>yf", function()
  copy(location(false))
end, { desc = "Copy path:line (relative)" })
keymap.set({ "n", "x" }, "<leader>yp", function()
  copy(location(true))
end, { desc = "Copy path:line (absolute)" })
keymap.set("x", "<leader>yc", function()
  local s, e = selected_lines()
  local loc = location(false)
  local code = table.concat(vim.api.nvim_buf_get_lines(0, s - 1, e, false), "\n")
  copy(("```%s %s\n%s\n```"):format(vim.bo.filetype, loc, code), "code block " .. loc)
end, { desc = "Copy selection as code block" })

keymap.set("n", "x", '"_x')

keymap.set("n", "<C-/>", "<cmd>ToggleTerm<cr>", opts)

-- Escape using jk
keymap.set("i", "jk", "<Esc>", opts)

-- Increment/decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Select all
keymap.set("n", "<C-a>", function()
  vim.cmd.normal({ "ggVG", bang = true })
end, { silent = true })

-- Save file and quit
keymap.set("n", "<Leader>w", ":update<Return>", opts)
keymap.set("n", "<Leader>q", ":quit<Return>", opts)
keymap.set("n", "<Leader>Q", ":qa<Return>", opts)

-- root dir
vim.keymap.set("n", "<leader>E", "<cmd>Neotree toggle<CR>", { desc = "Explorer NeoTree (root dir)" })

-- reveal current buffer in neotree
vim.keymap.set("n", "<leader>fe", function()
  local current_file = vim.fn.expand("%:p")
  if current_file ~= "" then
    vim.cmd("Neotree reveal " .. current_file)
  else
    vim.cmd("Neotree toggle")
  end
end, { desc = "Reveal current file in NeoTree" })

-- Oil (create/rename/delete files & folders)
keymap.set("n", "<leader>o", ":Oil<Return>", opts)

-- current dir (with safety check)
keymap.set("n", "<leader>e", function()
  local current_file = vim.fn.expand("%:p")
  if current_file ~= "" and vim.fn.isdirectory(vim.fn.expand("%:p:h")) == 1 then
    vim.cmd("Neotree toggle dir=" .. vim.fn.expand("%:p:h"))
  else
    vim.cmd("Neotree toggle")
  end
end, { desc = "Explorer NeoTree (cwd)" })

-- File explorer with NvimTree
-- keymap.set("n", "<Leader>f", ":NvimTreeFindFile<Return>", opts)
-- keymap.set("n", "<Leader>t", ":NvimTreeToggle<Return>", opts)

-- Competitest
keymap.set("n", "<Leader>cprc", ":CompetiTest receive contest<Return>", opts)
keymap.set("n", "<Leader>cprp", ":CompetiTest receive problem<Return>", opts)
keymap.set("n", "<Leader>cps", ":CompetiTest run<Return>", opts)
keymap.set("n", "<Leader>cpu", ":CompetiTest show_ui<Return>", opts)

-- Tabs
keymap.set("n", "te", ":tabedit")
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
keymap.set("n", "tw", ":tabclose<Return>", opts)

-- Split window
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)

-- Move window
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Resize window
keymap.set("n", "<M-h>", "5<C-w><")
keymap.set("n", "<M-l>", "5<C-w>>")
keymap.set("n", "<M-k>", "5<C-w>+")
keymap.set("n", "<M-j>", "5<C-w>-")

vim.schedule(function()
  vim.keymap.del("i", "<Tab>")
  vim.keymap.set("i", "<Tab>", "<Tab>", { noremap = true, silent = true })
end)
-- Next/prev diagnostic: LazyVim's ]d / [d (<C-j> stays with vim-tmux-navigator)
