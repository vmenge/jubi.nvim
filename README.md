# jubi.nvim

A dark Neovim colorscheme based on [Ghostty](https://ghostty.org/)'s Jubi theme.

This was vibe coded. Even the readme.

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "vmenge/jubi.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd("colorscheme jubi")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "vmenge/jubi.nvim",
  config = function()
    vim.cmd("colorscheme jubi")
  end,
}
```

## Plugin Support

- Treesitter
- Telescope
- GitSigns
- LSP diagnostics
- indent-blankline
