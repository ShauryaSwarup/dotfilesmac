-- Overrides for LazyVim's `lang.java` extra (imported in config/lazy.lua).
-- The extra already handles: one jdtls per project, mason install, lombok,
-- per-project data dirs, DAP + JUnit test runner, and keymaps.
-- Machine-specific project layouts go in lua/plugins/work.lua (gitignored, optional).
return {
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      -- The main-class scan runs on every attach and is slow on big workspaces.
      -- Tests (<leader>tt/tr) and remote attach still work without it.
      dap_main = false,
    },
  },
}
