-- Neovim config - Ralf Allar
--
-- small Lua-Config based on the vimrc.
-- default neovim settings were deleted
-- -----------------------------------------------

-- Visual
vim.opt.termguicolors = true                                                                                  -- Enable 24-bit true color in the terminal
vim.opt.background = "dark"                                                                                   -- Optimize colors for a dark background
vim.cmd.colorscheme("lunaperche")                                                                             -- Use the built-in "lunaperche" color scheme
vim.opt.title = true                                                                                          -- Set the terminal window title to the file name
-- vim.opt.showcmd = true                                                                                     -- Neovim default, no need to set: Show partially typed commands in the bottom right

-- open new windows right and below
vim.opt.splitright = true                                                                                     -- Open vertical splits to the right
vim.opt.splitbelow = true                                                                                     -- Open horizontal splits below

-- Status line
vim.opt.statusline = "%F%m%r%h%w%=(%{&ff}/%Y) (line %l/%L, col %c)"                                           -- Custom status line: path, flags, file format/type, line and column

-- Wildmenu
-- tab completion shows all results
-- vim.opt.wildmode = "full"                                                                                  -- Neovim default, no need to set: Tab-complete shows all command-line matches at once

-- Search (ignore case if no upper case in the search)
vim.opt.ignorecase = true                                                                                     -- Ignore case when searching
vim.opt.smartcase = true                                                                                      -- ...unless the pattern contains an uppercase letter

-- Clear search highlight with Backspace
vim.keymap.set("n", "<BS>", "<cmd>nohlsearch<CR>", { silent = true })                                         -- Backspace clears the search highlighting

-- Line numbers
vim.opt.number = true                                                                                         -- Show the absolute line number on the current line
vim.opt.relativenumber = true                                                                                 -- Show relative line numbers on all other lines

-- Display
-- vim.opt.linebreak = true                                                                                   -- No effect while wrap is off: Wrap long lines at word boundaries (if wrap is on)
vim.opt.wrap = false                                                                                          -- Do not wrap long lines
vim.opt.scrolloff = 3                                                                                         -- Keep 3 lines visible above/below the cursor
vim.opt.sidescrolloff = 5                                                                                     -- Keep 5 columns visible left/right of the cursor
vim.opt.signcolumn = "yes"                                                                                    -- Always show the sign column to avoid text shifting

-- File handling
vim.opt.fileformats = { "unix", "dos", "mac" }                                                                -- Detect line endings in this order: unix, dos, mac
-- vim.opt.swapfile = true                                                                                    -- Neovim default, no need to set: Use swap files (also acts as a lock for concurrent edits)
vim.opt.backup = false                                                                                        -- Do not keep a backup file after saving
vim.opt.writebackup = false                                                                                   -- Do not create a temporary backup while writing

-- Tabs & Indentation
vim.opt.softtabstop = 2                                                                                       -- Tab key inserts 2 spaces
vim.opt.tabstop = 2                                                                                           -- A tab character is displayed 2 columns wide
vim.opt.shiftwidth = 2                                                                                        -- Indent with >> and << by 2 columns
vim.opt.expandtab = true                                                                                      -- Insert spaces instead of tab characters

-- Performance
vim.opt.updatetime = 300                                                                                      -- Swap file write delay / CursorHold event after 300 ms
-- Persistent undo (undodir stays at the Neovim default: ~/.local/state/nvim/undo)
vim.opt.undofile = true                                                                                       -- Save undo history to disk
-- vim.opt.undolevels = 1000                                                                                  -- Neovim default, no need to set: Keep up to 1000 undoable changes
-- vim.opt.undoreload = 10000                                                                                 -- Neovim default, no need to set: Save up to 10000 lines for undo on buffer reload

-- System clipboard (use system clipboard)
vim.opt.clipboard = "unnamedplus"                                                                             -- Use the system clipboard as the default register

-- Show <tab> and trailing spaces
vim.o.list = true                                                                                             -- Show tabs and trailing spaces visibly

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {                                                                 -- Run a callback after text is yanked
  callback = function()                                                                                       -- Function executed on every yank
    (vim.hl or vim.highlight).on_yank({ timeout = 150 })                                                      -- Flash the yanked text for 150 ms
  end,                                                                                                        -- End of the callback function
})                                                                                                            -- End of the autocmd definition

-- Restore the last cursor position when reopening a file
vim.api.nvim_create_autocmd("BufReadPost", {                                                                  -- Run a callback after a file is read into a buffer
  callback = function()                                                                                       -- Function executed for every opened file
    local mark = vim.api.nvim_buf_get_mark(0, '"')                                                            -- Get the saved cursor position (the " mark)
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(0) then                                         -- Only if that line still exists in the file
      vim.api.nvim_win_set_cursor(0, mark)                                                                    -- Jump to the saved position
    end                                                                                                       -- End of the if (line exists)
  end,                                                                                                        -- End of the callback function
})                                                                                                            -- End of the autocmd definition
