-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Show edits an agent makes in another pane as they happen; LazyVim only reloads files when Neovim gets focus.
-- Runs only while unfocused, and only checks visible files without unsaved changes (one stat each per second).
local reload = assert(vim.uv.new_timer())
local reload_group = vim.api.nvim_create_augroup("reload_unfocused", { clear = true })
local function reload_visible()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].buftype == "" and not vim.bo[buf].modified and vim.api.nvim_buf_get_name(buf) ~= "" then
      vim.cmd("silent! checktime " .. buf)
    end
  end
end
vim.api.nvim_create_autocmd("FocusLost", {
  group = reload_group,
  callback = function()
    reload:start(1000, 1000, vim.schedule_wrap(reload_visible))
  end,
})
vim.api.nvim_create_autocmd("FocusGained", {
  group = reload_group,
  callback = function()
    reload:stop()
  end,
})

-- Over ssh, LazyVim keeps yanks out of the system clipboard, because reading it back on every `p` is slow.
-- Send yanks (yy, y in any visual mode) to the local machine's clipboard, but let `p` keep using Neovim's own copy.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("yank_to_clipboard", { clear = true }),
  callback = function()
    local ev = vim.v.event
    if vim.o.clipboard == "" and ev.operator == "y" and ev.regname == "" then
      vim.fn.setreg("+", ev.regcontents, ev.regtype)
    end
  end,
})
