return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<c-\>]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      persist_mode = false,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },
    })

    local Terminal = require("toggleterm.terminal").Terminal

    -- Lazygit terminal
    local lazygit = Terminal:new({
      cmd = "lazygit",
      dir = "git_dir",
      direction = "float",
      float_opts = {
        border = "double",
      },
      on_open = function(term)
        vim.cmd("startinsert!")
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
      on_close = function(term)
        vim.cmd("startinsert!")
      end,
    })

    -- Node REPL terminal
    local node = Terminal:new({
      cmd = "node",
      direction = "float",
      float_opts = {
        border = "double",
      },
    })

    -- Python REPL terminal
    local python = Terminal:new({
      cmd = "python3",
      direction = "float",
      float_opts = {
        border = "double",
      },
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>gg", function()
      lazygit:toggle()
    end, { desc = "Lazygit" })
    vim.keymap.set("n", "<leader>tn", function()
      node:toggle()
    end, { desc = "Node REPL" })
    vim.keymap.set("n", "<leader>tp", function()
      python:toggle()
    end, { desc = "Python REPL" })
    -- Several float terminals that share one spot: only the current one is shown, the title says which.
    local floats, current = {}, 0
    local function show(i)
      for _, t in ipairs(floats) do
        if t:is_open() then
          t:close()
        end
      end
      current = i
      floats[i].display_name = (" Terminal %d/%d "):format(i, #floats)
      floats[i]:open()
    end
    local function new_float()
      local t
      t = Terminal:new({
        direction = "float",
        on_exit = function()
          for i, f in ipairs(floats) do
            if f == t then
              table.remove(floats, i)
              current = math.min(current, #floats)
              break
            end
          end
        end,
      })
      table.insert(floats, t)
      show(#floats)
    end
    local function toggle_float()
      if #floats == 0 then
        return new_float()
      end
      if floats[current]:is_open() then
        floats[current]:close()
      else
        show(current)
      end
    end
    local function cycle(step)
      if #floats > 0 then
        show((current - 1 + step) % #floats + 1)
      end
    end
    vim.keymap.set("n", "<leader>tf", toggle_float, { desc = "Float Terminal" })
    vim.keymap.set("n", "<leader>tN", new_float, { desc = "New Float Terminal" })
    vim.keymap.set("n", "<leader>t]", function()
      cycle(1)
    end, { desc = "Next Float Terminal" })
    vim.keymap.set("n", "<leader>t[", function()
      cycle(-1)
    end, { desc = "Previous Float Terminal" })
    vim.keymap.set(
      "n",
      "<leader>th",
      "<cmd>ToggleTerm size=10 direction=horizontal<cr>",
      { desc = "Horizontal Terminal" }
    )
    vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm size=80 direction=vertical<cr>", { desc = "Vertical Terminal" })

    -- Buffer-local: global terminal maps also hit the fzf-lua picker and yazi, which run in terminals too.
    vim.api.nvim_create_autocmd("TermOpen", {
      pattern = "term://*toggleterm#*",
      callback = function(ev)
        local map = function(lhs, rhs, desc)
          vim.keymap.set("t", lhs, rhs, { buffer = ev.buf, desc = desc })
        end
        map("<esc>", [[<C-\><C-n>]], "Exit terminal mode")
        -- A float has no neighbours, so the shell gets the key there (Ctrl+L clears, Ctrl+K kills line, ...).
        local function nav(key, dir)
          return function()
            if vim.api.nvim_win_get_config(0).relative ~= "" then
              vim.api.nvim_chan_send(vim.b[ev.buf].terminal_job_id, vim.keycode(key))
            else
              vim.cmd.wincmd(dir)
            end
          end
        end
        map("<C-h>", nav("<C-h>", "h"), "Go to left window")
        map("<C-j>", nav("<C-j>", "j"), "Go to lower window")
        map("<C-k>", nav("<C-k>", "k"), "Go to upper window")
        map("<C-l>", nav("<C-l>", "l"), "Go to right window")
      end,
    })
  end,
}
