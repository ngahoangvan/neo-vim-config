-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.opt.spell = false

if vim.g.vscode then
  -- Rename the current file using VS Code's workbench command
  vim.keymap.set("n", "<leader>rn", function()
    vim.fn.VSCodeNotify("workbench.files.action.renameFile")
  end, { desc = "Rename current file" })
end
