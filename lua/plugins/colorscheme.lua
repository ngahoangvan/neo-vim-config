return {
  { "olimorris/onedarkpro.nvim", priority = 1000 },
  -- LazyVim lazy-loads tokyonight, which hides it from the Space uC theme picker.
  { "folke/tokyonight.nvim", lazy = false, priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "onedark" } },
}
