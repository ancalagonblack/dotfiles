-- Pick your active theme:
local active_theme = "nordic"

function ColorMyPencils(color)
  color = color or active_theme
  vim.cmd.colorscheme(color)

  -- Blend Neovim and floating windows seamlessly into your terminal background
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

local nightfox_themes = {
  carbonfox = true,
  nightfox = true,
  nordfox = true,
}

return {
  -- ------------------------------------------------------------------
  -- Blue-Heavy (Zero-Green / Cold)
  -- ------------------------------------------------------------------
  {
    "AlexvZyl/nordic.nvim",
    lazy = (active_theme ~= "nordic"),
    priority = 1000,
    config = function()
      require("nordic").setup({
        transparent = {
          bg = true,
          float = true,
        },
        -- Optional: uncomment for zero-green strings (frost blue instead of sage green)
        -- on_highlight = function(highlights, palette)
        --   highlights.String = { fg = palette.blue1 }
        --   highlights["@string"] = { fg = palette.blue1 }
        -- end,
      })
      if active_theme == "nordic" then
        ColorMyPencils("nordic")
      end
    end,
  },
  {
    "EdenEast/nightfox.nvim",
    lazy = not nightfox_themes[active_theme],
    priority = 1000,
    config = function()
      require("nightfox").setup({
        options = { transparent = true },
        palettes = {
          carbonfox = {
            -- Replace green tokens (like strings) with electric blue
            green = "#78a9ff",
          },
          nightfox = {
            green = "#719cd6",
          },
          nordfox = {
            green = "#81a1c1",
          },
        },
      })
      if nightfox_themes[active_theme] then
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
