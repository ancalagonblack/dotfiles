local map = vim.keymap.set

-- File explorer (Netrw)
map("n", "<leader>pv", vim.cmd.Ex, { desc = "Open Netrw file explorer" })

-- Move highlighted lines up/down in Visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor centered during jumps & line joins
map("n", "J", "mzJ`z", { desc = "Join line keeping cursor position" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half-page down centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half-page up centered" })
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Prev search result centered" })

-- Paste / delete without overwriting yank register, and yank to system clipboard
map("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete to void register" })

-- Misc quality of life
map("i", "<C-c>", "<Esc>", { desc = "Exit insert mode" })
map("n", "Q", "<nop>", { desc = "Disable Ex mode" })
map("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", { desc = "Open tmux-sessionizer" })

-- Search & replace word under cursor / chmod +x / Go err snippet
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make current file executable" })
map("n", "<leader>ee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>", { desc = "Insert Go error check" })

-- Location list navigation (Quickfix uses built-in ]q / [q so <C-j>/<C-k> stay free for Harpoon)
map("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Next location list item" })
map("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Prev location list item" })

-- LSP format & restart (uses Neovim 0.12 built-in :lsp restart)
map("n", "<leader>f", function()
  vim.lsp.buf.format()
end, { desc = "Format buffer via LSP" })

map("n", "<leader>zig", function()
  if vim.fn.has("nvim-0.12") == 1 then
    vim.cmd("lsp restart")
  else
    vim.cmd("LspRestart")
  end
end, { desc = "Restart LSP" })

-- Built-in Undotree on Neovim 0.12+ (falls back to mbbill/undotree on <= 0.11)
map("n", "<leader>u", function()
  if vim.fn.has("nvim-0.12") == 1 then
    vim.cmd.packadd("nvim.undotree")
    vim.cmd.Undotree()
  else
    vim.cmd.UndotreeToggle()
  end
end, { desc = "Toggle Undotree" })

-- Quick access to plugin configs, Lazy UI, and sourcing current file
map("n", "<leader>vpp", "<cmd>Ex ~/.dotfiles/nvim/.config/nvim/lua/plugins<CR>", { desc = "Open plugins folder" })
map("n", "<leader>l", "<cmd>Lazy<CR>", { desc = "Open Lazy plugin manager" })
map("n", "<leader><leader>", "<cmd>source %<CR>", { desc = "Source current file" })
