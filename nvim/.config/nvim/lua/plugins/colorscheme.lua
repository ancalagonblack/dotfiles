function ColorMyPencils(color)
  color = color or "oxocarbon"
  vim.cmd.colorscheme(color)

  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
  {
    "nyoom-engineering/oxocarbon.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      ColorMyPencils("oxocarbon")
    end,
  },
  -- Optional extra themes (0ms startup cost; use :lua ColorMyPencils("rose-pine"))
  { "rose-pine/neovim", name = "rose-pine", lazy = true },
  { "ellisonleao/gruvbox.nvim", lazy = true },
  { "EdenEast/nightfox.nvim", lazy = true },
  { "savq/melange-nvim", lazy = true },
  { "neg-serg/neg.nvim", name = "neg-serg", lazy = true },
  { "thedenisnikulin/vim-cyberpunk", lazy = true },
}
