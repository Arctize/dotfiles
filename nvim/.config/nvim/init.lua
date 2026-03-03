-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
-- This is mostly a subset of https://www.lazyvim.org/plugins/ because the default set is overkill.
require("lazy").setup({
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {} },

  { 'nvim-mini/mini.pairs', version = '*' },

  { 'folke/which-key.nvim', event = "VeryLazy", opts = {} },

  { "stevearc/conform.nvim", event = "BufWritePre", opts = { format_on_save = { lsp_fallback = true } } },

  { "neovim/nvim-lspconfig"},

  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {} },

  { "stevearc/aerial.nvim", dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, opts = {} },

  { "nvim-treesitter/nvim-treesitter"},
})

require('mini.pairs').setup()

-- Options
vim.opt.foldmethod = "marker"
vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver1,r-cr-o:hor1"
vim.opt.number = true
vim.opt.list = true
vim.opt.listchars = { tab = "▸ ", trail = "¬", nbsp = "¬" }
vim.opt.cursorline = true
vim.opt.scrolloff = 3
vim.opt.mouse = "a"
vim.opt.ruler = true
vim.opt.showmode = false
vim.opt.cindent = true
vim.opt.swapfile = false

-- Persistent undo
if vim.fn.has("persistent_undo") == 1 then
  vim.opt.undofile = true
  vim.opt.undodir = vim.env.HOME .. "/.cache/undo"
  vim.opt.undolevels = 1000
  vim.opt.undoreload = 10000
end

-- Keymaps
local map = function(mode, lhs, rhs, opts)
  opts = opts or { silent = true }
  vim.keymap.set(mode, lhs, rhs, opts)
end

map("n", "<F5>",        ":UndotreeToggle<CR>")
map("n", "<C-s>",       ":w<CR>")
map("n", "<C-t>",       function() require("conform").format({ async = true, lsp_fallback = true }) end)
map("n", "<leader>ec",  ":e $MYVIMRC<CR>")
map("n", "<leader>sc",  ":source $MYVIMRC<CR>")
map("n", "<Space>",     ":NvimTreeToggle<CR>")
map("n", "<leader>tb",  ":AerialToggle<CR>")
map("n", "<leader>n",   ":set number! number?<CR>")
map("n", "<leader>w",   ":set wrap! wrap?<CR>")
map("n", "<leader>bb",  "<C-^>")

-- Close Neovim if nvim-tree is the last window
vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local wins = vim.api.nvim_list_wins()
    local real = vim.tbl_filter(function(w)
      return vim.bo[vim.api.nvim_win_get_buf(w)].buftype == ""
    end, wins)
    if #real == 0 then
      vim.cmd("NvimTreeClose")
    end
  end,
})
