return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ty = {
        -- .venv before pyproject.toml: in uv workspaces, members have a pyproject.toml but imports start at the repo root
        root_markers = { "ty.toml", ".venv", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
      },
      -- Not in the Mason registry: npm install -g tsrs
      tsrs = { mason = false },
    },
  },
}
