-- Pick your active theme:
local active_theme = "ashen"

function ColorMyPencils(color)
  color = color or active_theme
  vim.cmd.colorscheme(color)

  -- Blend Neovim and floating windows seamlessly into Ghostty's background
  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

-- Helper so only the active plugin theme loads on startup (others stay 0ms lazy)
local function theme_spec(repo, theme_name, opts)
  opts = opts or {}
  local is_active = (active_theme == theme_name)
  local spec = {
    repo,
    lazy = not is_active,
    priority = 1000,
    config = function()
      if is_active then
        ColorMyPencils(theme_name)
      end
    end,
  }
  for k, v in pairs(opts) do
    spec[k] = v
  end
  return spec
end

-- Support built-in Neovim themes if chosen (e.g. "lunaperche")
local builtins = { lunaperche = true, habamax = true, retrobox = true, sorbet = true }
if builtins[active_theme] then
  ColorMyPencils(active_theme)
end

return {
  -- ------------------------------------------------------------------
  -- Blue-Heavy (Zero-Green)
  -- ------------------------------------------------------------------
  {
    "EdenEast/nightfox.nvim",
    lazy = (active_theme ~= "carbonfox" and active_theme ~= "nightfox"),
    priority = 1000,
    config = function()
      require("nightfox").setup({
        options = { transparent = true },
        palettes = {
          carbonfox = {
            -- Replace green tokens (like strings) with electric blue
            green = "#78a9ff",
          },
        },
      })
      if active_theme == "carbonfox" or active_theme == "nightfox" then
        ColorMyPencils(active_theme)
      end
    end,
  },
  theme_spec("cocopon/iceberg.vim", "iceberg"),

  -- ------------------------------------------------------------------
  -- Red-Heavy (Zero-Green)
  -- ------------------------------------------------------------------
  theme_spec("ficd0/ashen.nvim", "ashen"),
  theme_spec("kungfusheep/mfd.nvim", "mfd-scarlet"),

  -- ------------------------------------------------------------------
  -- Extra Collection (0ms startup cost; preview via :lua ColorMyPencils("..."))
  -- ------------------------------------------------------------------
  theme_spec("nyoom-engineering/oxocarbon.nvim", "oxocarbon"),
  theme_spec("rose-pine/neovim", "rose-pine", { name = "rose-pine" }),
  theme_spec("ellisonleao/gruvbox.nvim", "gruvbox"),
  theme_spec("savq/melange-nvim", "melange"),
  theme_spec("neg-serg/neg.nvim", "neg", { name = "neg-serg" }),
  theme_spec("thedenisnikulin/vim-cyberpunk", "cyberpunk"),
}
