-- Neovim config - Ralf Allar
--
-- small Lua-Config based on the vimrc.
-- default neovim settings were deleted
-- -----------------------------------------------

-- Visual
vim.opt.termguicolors = true
vim.cmd.colorscheme("industry")
vim.opt.background = "dark"
vim.opt.title = true
vim.opt.showcmd = true

-- open new windows right and below
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Status line
vim.opt.statusline = "%F%m%r%h%w%=(%{&ff}/%Y) (line %l/%L, col %c)"

-- Wildmenu
-- tab completion shows all results
vim.opt.wildmode = "full"

-- Search (ignore case if no upper case in the search)
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Clear search highlight with Backspace
vim.keymap.set("n", "<BS>", "<cmd>nohlsearch<CR>", { silent = true })

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Display
vim.opt.linebreak = true
vim.opt.wrap = false
vim.opt.scrolloff = 3
vim.opt.sidescrolloff = 5
vim.opt.signcolumn = "yes"

-- File handling
vim.opt.fileformats = { "unix", "dos", "mac" }
vim.opt.swapfile = true
vim.opt.backup = false
vim.opt.writebackup = false

-- Tabs & Indentation
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- Performance
vim.opt.updatetime = 300
-- Persistent undo (undodir bleibt Neovim-Default: ~/.local/state/nvim/undo)
vim.opt.undofile = true
vim.opt.undolevels = 1000
vim.opt.undoreload = 10000

-- Sync clipboard between OS and Neovim. Schedule the setting after `UiEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:help 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- Show <tab> and trailing spaces
vim.o.list = true

-- lazyvim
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

local plugins = {}
local opts = {}

require("lazy").setup(plugins, opts)

