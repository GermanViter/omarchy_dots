# Neovim config

This config is based on [sergentbne/nvim-config](https://github.com/sergentbne/nvim-config).

## Changes from the original

- **Theme**: the colorscheme follows the active [Omarchy](https://omarchy.org/) theme, so Neovim changes when the system theme changes (`lua/plugins/theme.lua`).
- **Harpoon**: added [harpoon.nvim](https://github.com/ThePrimeagen/harpoon/tree/harpoon2) for marking files and jumping between them (`lua/plugins/harpoon.lua`).
- **Java LSP**: added the `jdtls` language server (`lua/plugins/nvim-lspconfig.lua`).

## Running the original config

```
nix run "git+https://github.com/sergentbne/nvim-config.git"
```
