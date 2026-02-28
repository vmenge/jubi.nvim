local M = {}

M.config = {}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "jubi"

  local palette = require("jubi.palette")
  local highlights = require("jubi.highlights").get(palette)

  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Terminal colors
  vim.g.terminal_color_0 = "#3b3750"
  vim.g.terminal_color_1 = "#cf7b98"
  vim.g.terminal_color_2 = "#90a94b"
  vim.g.terminal_color_3 = "#6ebfc0"
  vim.g.terminal_color_4 = "#576ea6"
  vim.g.terminal_color_5 = "#bc4f68"
  vim.g.terminal_color_6 = "#75a7d2"
  vim.g.terminal_color_7 = "#c3d3de"
  vim.g.terminal_color_8 = "#a874ce"
  vim.g.terminal_color_9 = "#de90ab"
  vim.g.terminal_color_10 = "#bcdd61"
  vim.g.terminal_color_11 = "#87e9ea"
  vim.g.terminal_color_12 = "#8c9fcd"
  vim.g.terminal_color_13 = "#e16c87"
  vim.g.terminal_color_14 = "#b7c9ef"
  vim.g.terminal_color_15 = "#d5e5f1"
end

return M
