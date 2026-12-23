local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

vim.o.number = true
vim.o.relativenumber = true
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2

require("lazy").setup({
  spec = {
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    { "nvim-tree/nvim-web-devicons" },
    { "pocco81/auto-save.nvim" },
    { "nvim-lualine/lualine.nvim", opts = {} },
    { "akinsho/toggleterm.nvim", version = "*", config = true },
    {
      "nvim-treesitter/nvim-treesitter", lazy = false, build = ":TSUpdate",
      branch = "main",
      setup = function ()
        require('nvim-treesitter').install({'c', 'lua', 'markdown'})
      end
    },
    {
      "nvim-telescope/telescope.nvim", version = '*',
      dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      }
    },
  },
  install = { colorscheme = { "catppuccin" } },
  checker = { enabled = true },
})

vim.cmd("colorscheme catppuccin")

vim.api.nvim_create_autocmd("FileType", {
  pattern = require("nvim-treesitter").get_installed(),
  callback = function() vim.treesitter.start() end,
})


local builtin = require("telescope.builtin")
vim.keymap.set('n', "<leader>f", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set('n', "<leader>g", builtin.live_grep, { desc = "Telescope live grep" })

local Terminal  = require('toggleterm.terminal').Terminal
local term = Terminal:new({ direction = "float" })

vim.keymap.set({"n", "v", "t"}, "<leader><leader>", function () term:toggle() end)
vim.keymap.set({'t'}, "<Esc>", [[<C-\><C-n>]], { noremap = true })
vim.keymap.set({'n', 't'}, "<C-h>", [[<C-\><C-n><C-w>h]], { noremap = true })
vim.keymap.set({'n', 't'}, "<C-j>", [[<C-\><C-n><C-w>j]], { noremap = true })
vim.keymap.set({'n', 't'}, "<C-k>", [[<C-\><C-n><C-w>k]], { noremap = true })
vim.keymap.set({'n', 't'}, "<C-l>", [[<C-\><C-n><C-w>l]], { noremap = true })

vim.keymap.set('n', "<A-k>", ":split<CR>", { desc = "Horizontal Split Below" })
vim.keymap.set('n', "<A-j>", ":rightbelow split<CR>", { desc = "Horizontal Split Above" })
vim.keymap.set('n', "<A-h>", ":vsplit<CR>", { desc = "Vertical Split Left" })
vim.keymap.set('n', "<A-l>", ":rightbelow vsplit<CR>", { desc = "Vertical Split Right" })

vim.keymap.set('n', '<Esc>', '<CMD>noh<CR>', { desc = 'Disable search highlighting' })
