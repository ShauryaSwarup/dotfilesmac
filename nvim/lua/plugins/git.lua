return {
  -- Side-by-side review of every changed file, e.g. after an agent run.
  -- In the view: q closes, ]f/[f next/prev file, ]c/[c next/prev hunk, g? help.
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    build = "./build.sh", -- compile the diff library from source instead of downloading a prebuilt binary
    init = function()
      -- Don't download the prebuilt file-watcher binary; the explorer falls back to polling for changes.
      vim.env.CODEDIFF_WATCHER_NO_AUTO_INSTALL = "1"
    end,
    keys = {
      { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "Review changes (side-by-side)" },
      { "<leader>gV", "<cmd>CodeDiff history %<cr>", desc = "File history (side-by-side)" },
    },
    opts = {},
  },
}
