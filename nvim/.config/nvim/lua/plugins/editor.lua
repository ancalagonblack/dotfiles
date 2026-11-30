return {
  {
    "tpope/vim-fugitive",
    cmd = "Git",
    keys = {
      { "<leader>gs", vim.cmd.Git, desc = "Git status (Fugitive)" },
    },
  },
  {
    "eandrju/cellular-automaton.nvim",
    cmd = "CellularAutomaton",
    keys = {
      { "<leader>mr", "<cmd>CellularAutomaton make_it_rain<CR>", desc = "Make it rain" },
    },
  },
  -- Automatic fallback only if running Neovim < 0.12 (0.12+ uses built-in :Undotree)
  {
    "mbbill/undotree",
    enabled = vim.fn.has("nvim-0.12") == 0,
    cmd = "UndotreeToggle",
  },
}
