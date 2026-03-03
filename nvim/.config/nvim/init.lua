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

-- Leader must be set before lazy
vim.g.mapleader = ";"

-- Plugins
require("lazy").setup({
  -- Statusline
  "vim-airline/vim-airline",

  -- Formatting
  "Chiel92/vim-autoformat",

  -- Undo tree
  "mbbill/undotree",

  -- Colorschemes
  "rafi/awesome-vim-colorschemes",
  "blueshirts/darcula",

  -- Completion
  {
    "Shougo/deoplete.nvim",
    build = ":UpdateRemotePlugins",
  },

  -- Snippets
  "SirVer/ultisnips",
  "honza/vim-snippets",

  -- Linting / make
  "neomake/neomake",

  -- File tree
  {
    "scrooloose/nerdtree",
    cmd = "NERDTreeToggle",
  },
  "Xuyuanp/nerdtree-git-plugin",

  -- LaTeX
  {
    "lervag/vimtex",
    ft = { "tex", "latex" },
  },

  -- Java decompiler
  "vim-scripts/JavaDecompiler.vim",

  -- Tag browser
  "majutsushi/tagbar",
})

-- Colorscheme
vim.cmd("colorscheme onedark")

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
map("n", "<C-t>",       ":Autoformat<CR>")
map("n", "<leader>ec",  ":e $MYVIMRC<CR>")
map("n", "<leader>sc",  ":source $MYVIMRC<CR>")
map("n", "<Space>",     ":NERDTreeToggle<CR>")
map("n", "<leader>tb",  ":TagbarToggle<CR>")
map("n", "<leader>n",   ":set number! number?<CR>")
map("n", "<leader>w",   ":set wrap! wrap?<CR>")
map("n", "<leader>bb",  "<C-^>")

-- Plugin config
vim.g.airline_powerline_fonts = 1
vim.g["deoplete#enable_at_startup"] = 1
vim.g.vimtex_view_general_viewer = "zathura"

-- Neomake: run on write
vim.fn["neomake#configure#automake"]("w")

-- Close Neovim if NERDTree is the last window
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    if vim.fn.winnr("$") == 1
      and vim.bo.filetype == "nerdtree"
      and vim.b.NERDTree ~= nil
      and vim.b.NERDTree:isTabTree()
    then
      vim.cmd("quit")
    end
  end,
})
