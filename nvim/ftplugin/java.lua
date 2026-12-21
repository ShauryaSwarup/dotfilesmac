-- jdtls needs Java 21+; an older JDK fails with "Client jdtls quit with exit code 13".
-- os_setenv applies to the whole nvim process, so resolve it once per session.
if not vim.g.jdk21_home then
  local pattern = vim.fn.has("mac") == 1 and "/Library/Java/JavaVirtualMachines/*21*.jdk/Contents/Home"
    or "/usr/lib/jvm/java-21*"
  local home = vim.fn.glob(pattern, false, true)[1]
  if home and vim.fn.executable(home .. "/bin/java") == 1 then
    vim.g.jdk21_home = home
    vim.uv.os_setenv("JAVA_HOME", home)
  end
end

-- jdtls formats using the buffer's indent settings, so the global 2-space default
-- would reindent 4-space Java files on save. Format manually with <leader>cf.
vim.opt_local.shiftwidth = 4
vim.opt_local.tabstop = 4
vim.b.autoformat = false
