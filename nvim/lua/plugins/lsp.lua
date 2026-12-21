return {
  -- tools
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "clangd",
        "shellcheck",
        "shfmt",
        "tailwindcss-language-server",
        "typescript-language-server",
        "css-lsp",
        -- luacheck/gopls removed: their toolchains (luarocks/go) are not
        -- installed on this laptop, so Mason would fail to install them on
        -- startup. Re-add once the toolchains are set up if needed.
      })
    end,
  },

  -- lsp servers
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = true,
      },
      servers = {
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--query-driver=/opt/homebrew/bin/g++",
          },
          init_options = {
            compilationDatabasePath = ".",
          },
        },
      },
    },
  },
}
