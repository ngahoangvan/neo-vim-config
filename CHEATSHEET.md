# Neovim cheatsheet

`Space` is the leader key. Press `Space` and wait: a popup lists what you can press next.
`Space sk` searches every shortcut.

## The ten to learn first

| Key | Action |
|---|---|
| `Space Space` | find file |
| `Space /` | search text in project |
| `Space e` | file tree |
| `Shift+h` / `Shift+l` | previous / next open file |
| `Space bd` | close file |
| `gd` | go to definition |
| `Ctrl+o` | jump back |
| `K` | show docs |
| `Space \|` | split side by side |
| `Ctrl+s` | save |

## Find files and text

| Key | Action |
|---|---|
| `Space Space` | find file in project |
| `Space /` | search text in project |
| `Space fr` | recent files |
| `Space ,` | switch between open files |

Inside the picker:

| Key | Action |
|---|---|
| `Ctrl+j` / `Ctrl+k` | down / up |
| `Enter` | open |
| `Ctrl+v` / `Ctrl+s` | open in side-by-side / top-bottom split |
| `Alt+h` | toggle hidden files |
| `Alt+i` | toggle gitignored files (`.env`, `__pycache__`) |
| `Ctrl+f` / `Ctrl+b` | scroll preview down / up |
| `F4` | show / hide preview |
| `Esc` | close |

Images and PDFs (first page) show in the preview.
In an opened image: `Ctrl+d` / `Ctrl+u` scroll half a page, `gg` / `G` jump to top / bottom.
In an opened PDF: `]p` / `[p` next / previous page, `5]p` jumps 5 pages.
`:!open %` opens it in macOS Preview, for zooming.
If `Alt` types odd characters: iTerm2 > Settings > Profiles > Keys > Left Option key > `Esc+`.

## File tree (`Space e`)

| Key | Action |
|---|---|
| `l` / `h` | open / close folder |
| `s` / `S` | open in side-by-side / top-bottom split |
| `Shift+h` | show / hide hidden files |
| `a` / `r` / `d` | add / rename / delete |
| `y` / `x` / `p` | copy / cut / paste |
| `P` | toggle preview |
| `?` | help |

## Yazi file manager

| Key | Action |
|---|---|
| `Space y` | open at current file |
| `Space Y` | open at project folder |
| `h` / `l` / `j` / `k` | parent / enter / down / up |
| `Enter` | open file in nvim |
| `Ctrl+v` / `Ctrl+x` | open in side-by-side / top-bottom split |
| `Ctrl+s` | search text in this folder |
| `Space` | select file (then open several at once) |
| `q` | close |
| `F1` | help |

## Open files (the "tabs" at the top)

| Key | Action |
|---|---|
| `Shift+h` / `Shift+l` | previous / next |
| `Space bj` | jump to one by letter |
| `Space bb` | last used file |
| `Space bd` | close this one |
| `Space bo` | close all others |
| `Space bl` / `Space br` | close all to the left / right |
| `Space bp` | pin / unpin |
| `Space bP` | close all not pinned |
| `[B` / `]B` | move left / right |

## Splits

| Key | Action |
|---|---|
| `Space \|` | split side by side |
| `Space -` | split top and bottom |
| `Ctrl+h` `Ctrl+j` `Ctrl+k` `Ctrl+l` | move left / down / up / right |
| `Space wd` | close split |
| `Space wm` | zoom split, again to restore |
| `Ctrl+w` `o` | keep only this split |
| `Ctrl+w` `=` | equal sizes |
| `Ctrl+w` `>` / `<` | wider / narrower |

## Terminal

| Key | Action |
|---|---|
| `Space th` | open at the bottom, again to close |
| `Ctrl+\` | hide / show, from anywhere |
| `Ctrl+k` / `Ctrl+j` | go to file / back to terminal |
| `Esc` | stop typing (scroll, copy); `i` to type again |

Hiding keeps the shell and anything running in it. `exit` ends it.

Floating terminals (title shows which one, e.g. `Terminal 2/3`):

| Key | Action |
|---|---|
| `Space tf` | show / hide |
| `Space tN` | new one |
| `Space t]` / `Space t[` | next / previous |

Inside a terminal, press `Esc` first, then the `Space` key.

## Code (Python: ty, JS/TS: tsrs)

| Key | Action |
|---|---|
| `gd` | definition |
| `gr` | references |
| `gy` | type definition |
| `gI` | implementation |
| `Ctrl+o` / `Ctrl+i` | jump back / forward |
| `K` | docs |
| `Space ca` | code action (quick fix) |
| `Space cr` | rename everywhere |
| `Space cf` | format |
| `Space ss` | symbols in this file |
| `Space uh` | toggle inlay hints |

Errors:

| Key | Action |
|---|---|
| `]d` / `[d` | next / previous problem |
| `]e` / `[e` | next / previous error only |
| `Space cd` | full message for this line |
| `Space xx` | list all problems |

## Markdown

`.md` files show rendered: headings, bordered tables, no `**` or backticks.
The line under the cursor shows raw text so you can edit it.

| Key | Action |
|---|---|
| `Space um` | rendered / raw |
| `Space cp` | live preview in browser (updates as you type), again to stop |

In a PDF, `Space cp` opens it in your default PDF app (Preview).

## Themes

| Key | Action |
|---|---|
| `Space uC` | pick a theme with live preview (this session only) |

Permanent default: `colorscheme = "..."` in `lua/plugins/colorscheme.lua`.
Installed: `onedark`, `onedark_vivid`, `onedark_dark`, `onelight`, `tokyonight-night`, `-storm`, `-moon`, `-day`.

## Sessions (reopen files after quitting)

Saved automatically per folder when you quit (`Space qq`).

| Key | Action |
|---|---|
| `s` on the start screen | restore this folder's last session |
| `Space qs` | same, from anywhere |
| `Space ql` | restore the last session from any folder |
| `Space qS` | pick a session from a list |
| `Space qd` | don't save this session on quit |

## When something breaks

| Command | Use |
|---|---|
| `:LspRestart` | restart language servers |
| `:checkhealth vim.lsp` | see which server is running, and its root folder |
| `:Mason` | update ty |
| `npm install -g tsrs` | update tsrs (run in the shell) |

**Python imports not resolving?** ty looks for a `.venv` in the project root.
For any other name, put this in `ty.toml` at the root:

```toml
[environment]
python = "./myenv"
```

Then check `echo $VIRTUAL_ENV`: an activated environment beats the project's `.venv`.
