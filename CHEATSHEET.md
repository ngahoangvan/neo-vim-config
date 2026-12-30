# Neovim cheatsheet

`Space` is the leader key. Press `Space` and wait: a popup lists what you can press next.
`Space sk` searches every shortcut.

**Contents:** [Basics](#basics) · [Find and open files](#find-and-open-files) · [File tree](#file-tree-space-e) ·
[Yazi](#yazi-file-manager) · [Open files](#open-files-the-tabs-at-the-top) · [Splits](#splits) ·
[Terminal](#terminal) · [Code](#code-python-ty-jsts-tsrs) · [Markdown, images and PDFs](#markdown-images-and-pdfs) ·
[Themes](#themes) · [Sessions](#sessions-reopen-files-after-quitting) · [When something breaks](#when-something-breaks)

## Basics

The ten to learn first:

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

`Space qq` quits; your open files are saved as a [session](#sessions-reopen-files-after-quitting).

## Find and open files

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
| `Alt+i` | toggle gitignored files (`docs/`, `.env`, `__pycache__`) |
| `Alt+h` | toggle hidden files; **taken by OmniWM** (focus left), so it doesn't reach nvim |
| `Ctrl+f` / `Ctrl+b` | scroll preview down / up |
| `F4` | show / hide preview |
| `Esc` | close |

Hidden files are already included by default. `Alt` needs iTerm2 > Settings > Profiles > Keys > Left Option key > `Esc+`.

Open by path (works outside the project, which `Space Space` doesn't search):

| Key | Action |
|---|---|
| `:e /full/path` | open file; `Tab` completes, `~` = home, new path = new file on `:w` |
| `:e ` then `Ctrl+r` `+` | paste the copied path, then `Enter` |
| `gf` | open the path under the cursor; `Ctrl+o` to come back |
| `:vsplit /path` / `:split /path` | open in side-by-side / top-bottom split |

## File tree (`Space e`)

Opens automatically when nvim starts. `Ctrl+h` goes into it, `Ctrl+l` back to the file.

| Key | Action |
|---|---|
| `l` / `h` | open / close folder |
| `s` / `S` | open in side-by-side / top-bottom split |
| `Shift+h` | show / hide hidden and gitignored files (shown, dimmed, by default) |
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

Inside nvim, yazi previews images as coloured blocks; run `yazi` in its own iTerm2 tab for sharp previews.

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
| `Ctrl+w` `p` | back to the previous window (also gets you back into a picker) |
| `Space wd` | close split |
| `Space wm` | zoom split, again to restore |
| `Ctrl+w` `o` | keep only this split |
| `Ctrl+w` `=` | equal sizes |
| `Ctrl+w` `>` / `<` | wider / narrower |

## Terminal

Hiding a terminal keeps its shell and anything running in it. Typing `exit` ends it.
Entering a terminal always starts in typing mode.

Bottom terminal:

| Key | Action |
|---|---|
| `Space th` | open / close |
| `Ctrl+k` / `Ctrl+j` | go to the window above / back to the terminal (`Ctrl+w p` if you land in the tree) |
| `Esc` | stop typing (scroll, copy); `i` to type again |

Floating terminals (title shows which one, e.g. `Terminal 2/3`):

| Key | Action |
|---|---|
| `Space tf` | show / hide |
| `Ctrl+\` | hide / show, from anywhere, even while typing |
| `Space tN` | new one |
| `Space t]` / `Space t[` | next / previous |

In a float, `Ctrl+h/j/k/l` go to the shell (`Ctrl+L` clears the screen).
Inside any terminal, press `Esc` before a `Space` key.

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

## Markdown, images and PDFs

Markdown (`.md`) shows rendered: headings, bordered tables, no `**` or backticks.
The line under the cursor shows raw text so you can edit it.

| Key | Action |
|---|---|
| `Space um` | rendered / raw |
| `Space cp` | live preview in the browser (updates as you type), again to stop |

Images and PDFs show in the picker preview (PDFs: first page only) and open in nvim:

| Key | Action |
|---|---|
| `Ctrl+d` / `Ctrl+u` | scroll half a page |
| `gg` / `G` | top / bottom |
| `]p` / `[p` | next / previous PDF page; `5]p` jumps 5 pages |
| `Space cp` | open the PDF in Preview (zoom, search, all pages) |
| `:!open %` | open any image or PDF in its default macOS app |

## Themes

| Key | Action |
|---|---|
| `Space uC` | pick a theme with live preview (this session only) |

Permanent default: `colorscheme = "..."` in `lua/plugins/colorscheme.lua`.
Installed: `onedark`, `onedark_vivid`, `onedark_dark`, `onelight`, `tokyonight-night`, `-storm`, `-moon`, `-day`.

## Sessions (reopen files after quitting)

Saved automatically per folder when you quit (`Space qq`). Start nvim in the same folder to restore.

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
| `:Lazy` | update or inspect plugins |

**Python imports not resolving?** ty looks for a `.venv` in the project root.
For any other name, put this in `ty.toml` at the root:

```toml
[environment]
python = "./myenv"
```

Then check `echo $VIRTUAL_ENV`: an activated environment beats the project's `.venv`.
