return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master", -- Required for Neovim 0.11.x ("main" requires 0.12+)
  lazy = false,
  build = ":TSUpdate",
  main = "nvim-treesitter.configs",
  opts = {
    ensure_installed = {
      "javascript", "typescript", "c", "lua", "vim",
      "vimdoc", "query", "markdown", "markdown_inline",
    },
    sync_install = false,
    auto_install = true,
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
    },
    indent = { enable = true },
  },
}
