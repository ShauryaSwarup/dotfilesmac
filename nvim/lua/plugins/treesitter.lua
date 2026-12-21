-- LazyVim installs parsers (and the tree-sitter CLI via Mason) and enables
-- highlight/indent/folds per language. Only list parsers beyond LazyVim's defaults
-- and extras here; do not override `config`, or none of that runs.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "css", "prisma", "svelte", "graphql", "dockerfile", "gitignore" },
    },
  },
}
