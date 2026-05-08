# 💤 nvim

My Neovim config. Built on [LazyVim](https://github.com/LazyVim/LazyVim) —
because I'm a lazy vimmer and proud of it.

If you came here expecting a hand-rolled `init.lua` with 800 lines of Lua
glue, four custom statusline modules, and a bespoke fuzzy finder I wrote
on a weekend: wrong door. This is just LazyVim plus a handful of files
that make it feel like mine.

## Bring it everywhere

```sh
git clone https://github.com/monkey-programmer/nvim ~/.config/nvim
nvim
```

LazyVim auto-installs every plugin pinned in `lazy-lock.json` on first
launch. Done.

## What's in here

- **`lazyvim.json`** — extras enabled (Go, Docker, JSON, Markdown, TOML,
  Neo-tree, Claude Code).
- **`lua/plugins/nvim-lint.lua`** — workaround for a golangci-lint
  false-positive that hits Go workspace setups (`go.work` at root, no
  top-level `go.mod`). Forces directory-mode linting so typecheck can see
  sibling files in the same package.
- **`lua/plugins/theme.lua`**, **`omarchy-theme-hotreload.lua`** — theme
  wiring for [Omarchy](https://github.com/basecamp/omarchy).
- **`lua/plugins/snacks-animated-scrolling-off.lua`** — disables the
  smooth-scroll animation. I have things to do.
- **`plugin/after/transparency.lua`** — terminal background bleed.

Everything else is LazyVim defaults. That's the whole point.

## License

MIT — see [LICENSE](./LICENSE).
