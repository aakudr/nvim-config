# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Overview

- Purpose: This repository is a personal Neovim configuration (init.lua + lua/ tree) built around LazyVim / lazy.nvim. The entrypoint is init.lua which bootstraps lazy.nvim and then loads the config/ and plugins/ trees.
- High-level layout (big picture):
  - init.lua — top-level bootstrap that requires config.lazy
  - lua/config/
    - lazy.lua — lazy.nvim bootstrap and plugin manager setup (spec import of LazyVim and local plugins)
    - options.lua — Neovim option overrides
    - keymaps.lua — user keymaps set with vim.keymap.set
    - autocmds.lua — custom autocmds
  - lua/plugins/ — plugin specification files (Lazy.nvim-style plugin specs). Each file typically returns a table of plugin specs.
  - plugin/after/ — legacy-style plugin scripts (autocmds / highlight tweaks executed by runtimepath)
  - (misc) example plugin: lua/plugins/example.lua demonstrates how to declare/override specs

Important behaviors to know

- lazy.nvim is bootstrapped in lua/config/lazy.lua: if lazy.nvim is missing the bootstrap code will clone it. The lazy setup imports the LazyVim distribution and then imports local plugin specs from lua/plugins.
- Plugin specs: Add or override plugins by creating files under lua/plugins/*.lua that return Lazy.nvim specs (tables). Many existing examples in the example spec show patterns for adding dependencies, opts functions, event-based lazy-loading, and imports like "lazyvim.plugins.extras.*".
- Keymaps: Keymaps are centralized in lua/config/keymaps.lua and use local map = vim.keymap.set. Follow that pattern so future automation/editing is consistent.
- Colors & UI tweaks: There are plugin specs that set colorscheme (matteblack) and plugin/after/transparency.lua sets transparent highlights directly via vim.api.nvim_set_hl.
- Defaults: Most defaults come from LazyVim. This repo mostly customizes theme, snacks plugin settings (disables animated scroll), and a few plugin option overrides.

Common commands (how to develop and test the config)

- Start Neovim with this config (interactive):
  - nvim
  - or explicitly: nvim -u /home/nothing/.config/nvim/init.lua

- Install / update / manage plugins (interactive):
  - Open Neovim and run :Lazy  to open lazy.nvim UI
  - From the UI you can install, update, or remove plugins. You can also run :Lazy update or :Lazy sync in Neovim command mode.

- Headless plugin install/update (CI / automation):
  - Install (headless): nvim --headless -c "lua require('lazy').sync()" -c "qa"
  - Update (headless): nvim --headless -c "lua require('lazy').update()" -c "qa"
  Note: interactive :Lazy commands are safest when testing locally.

- Formatting & linting (examples used by the config):
  - Format Lua with stylua (ensure it's installed): stylua . --config-path <optional>
  - Lint Lua with luacheck: luacheck .
  - Shell files: shfmt (shfmt -w path/to/file)
  - Python linting used by mason setup: flake8 (flake8 path)
  These tools are referenced in the Mason ensure_installed list, but may need to be installed on the system or via your package manager.

- Running tests (this config currently has no test suite):
  - If you add Lua unit tests (busted): busted path/to/specified_test.lua
  - For a single test file: busted spec/some_test.lua --verbose

How to make common changes

- Add a plugin: create a new file under lua/plugins/ (or add to an existing spec). Return a table following lazy.nvim spec format. Use existing examples (example.lua and theme/snacks specs) as guidance.
- Change a keymap: edit lua/config/keymaps.lua. Use vim.keymap.set and include { desc = "..." } for discoverability.
- Change options or autocmds: edit lua/config/options.lua and lua/config/autocmds.lua respectively.
- UI tweaks that must run after plugins load: plugin/after/*.lua files are executed from runtimepath. Use them for highlight overrides and compatibility shims.

Notes for future Claude Code instances

- Do not modify LazyVim core files. Make changes by adding plugin specs or overriding via opts in lua/plugins/ or by editing lua/config/*.lua.
- Prefer to mirror existing patterns: plugin specs that return tables, opts functions to mutate parent opts, and using vim.keymap.set with desc metadata.
- When adjusting plugin lists, be aware lazy.lua sets defaults.lazy = false (custom plugins load at startup). Consider whether new plugin should be lazy-loaded.

Files to read first when onboarding

1. init.lua
2. lua/config/lazy.lua
3. lua/config/keymaps.lua
4. lua/plugins/* (to understand installed/overridden plugins)

That's all — use the above commands and structure to perform edits, add plugins, and validate changes. If a CLAUDE.md already exists, improve it by adding any new project-specific commands or clarifying non-obvious lazy.nvim behavior. Avoid changing LazyVim core; prefer local overrides.