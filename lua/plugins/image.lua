return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      -- iTerm2 >= 3.7.10 has kitty graphics + unicode placeholders, but snacks only knows kitty/ghostty/wezterm.
      -- Without placeholders snacks overlays the image and leaves it behind when the preview buffer changes.
      table.insert(require("snacks.image.terminal").envs(), {
        name = "iterm",
        env = { TERM_PROGRAM = "iTerm" },
        supported = true,
        placeholders = true,
      })

      -- snacks shrinks images to the window height and draws them on one buffer line, so tall ones can't scroll.
      -- Fit to width only and back every image row with a buffer line. 297 = max rows the kitty protocol can address.
      local image_buf = require("snacks.image.buf")
      local attach = image_buf.attach
      local function fit_width(buf, o)
        o.height = 297
        o.on_update_pre = function(placement)
          local rows = placement:state().loc.height
          if vim.api.nvim_buf_line_count(buf) ~= rows then
            -- Drops snacks' "loading" label, which can outlive the load.
            vim.api.nvim_buf_clear_namespace(buf, vim.api.nvim_create_namespace("snacks.image"), 0, -1)
            vim.bo[buf].modifiable = true
            vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(("\n"):rep(rows - 1), "\n"))
            vim.bo[buf].modifiable = false
            vim.bo[buf].modified = false
          end
          placement.opts.range = { 1, 0, rows, 0 }
        end
        return o
      end

      -- snacks shows only page 1 of a PDF. ]p / [p re-place the image with snacks' own `file#page=N` source;
      -- placement.new directly, because buf.attach rejects that source as an unknown file type.
      local function pdf_pages(buf, file)
        local pages = tonumber(vim.fn.system({ "pdfinfo", file }):match("Pages:%s+(%d+)")) or 1
        local page = 1
        local function go(step)
          page = math.max(1, math.min(pages, page + step * vim.v.count1))
          Snacks.image.placement.clean(buf)
          Snacks.image.placement.new(
            buf,
            file .. "#page=" .. page,
            fit_width(buf, { conceal = true, auto_resize = true })
          )
          vim.notify(("Page %d/%d"):format(page, pages), vim.log.levels.INFO, { id = "pdf_page", title = "PDF" })
        end
        vim.keymap.set("n", "]p", function()
          go(1)
        end, { buffer = buf, desc = "Next PDF Page" })
        vim.keymap.set("n", "[p", function()
          go(-1)
        end, { buffer = buf, desc = "Previous PDF Page" })
        vim.keymap.set("n", "<leader>cp", function()
          vim.ui.open(file)
        end, { buffer = buf, desc = "Open PDF in Default App" })
        if pages > 1 then
          vim.notify(
            ("Page 1/%d  ·  ]p next, [p previous"):format(pages),
            vim.log.levels.INFO,
            { id = "pdf_page", title = "PDF" }
          )
        end
      end

      image_buf.attach = function(buf, o)
        o = fit_width(buf, o or {})
        local file = o.src or vim.api.nvim_buf_get_name(buf)
        if not o.src and file:lower():match("%.pdf$") and vim.fn.executable("pdfinfo") == 1 then
          pdf_pages(buf, file)
        end
        return attach(buf, o)
      end

      opts.image = {
        enabled = true,
        -- Default "1920x1080>" also caps height, which makes tall screenshots unreadable.
        convert = { magick = { default = { "{src}[0]", "-scale", "1920x>" } } },
      }
    end,
  },
  {
    "ibhagwan/fzf-lua",
    opts = function(_, opts)
      -- LazyVim previews images with chafa when installed (yazi needs it); keep the sharp snacks preview instead.
      opts.previewers.builtin.extensions = {}
    end,
  },
}
