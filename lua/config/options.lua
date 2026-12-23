-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Here, not in the neo-tree spec: a spec `init` would replace LazyVim's, which hijacks `nvim <dir>`.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    vim.schedule(function()
      vim.cmd("Neotree show")
    end)
  end,
})
-- Restoring a session (Space qs, or `s` on the start screen) replaces all windows, the tree included.
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceLoadPost",
  callback = function()
    vim.schedule(function()
      vim.cmd("Neotree show")
    end)
  end,
})

-- `nvim .` leaves an empty buffer behind once neo-tree takes over the directory; drop it when a file opens.
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(ev)
    for _, b in ipairs(vim.api.nvim_list_bufs()) do
      if
        b ~= ev.buf
        and vim.bo[b].buflisted
        and vim.bo[b].buftype == ""
        and vim.api.nvim_buf_get_name(b) == ""
        and not vim.bo[b].modified
        and vim.api.nvim_buf_line_count(b) == 1
        and vim.api.nvim_buf_get_lines(b, 0, 1, false)[1] == ""
        and vim.fn.bufwinid(b) == -1
      then
        vim.api.nvim_buf_delete(b, {})
      end
    end
  end,
})
