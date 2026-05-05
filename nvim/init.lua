-- Welcome to Rowobin's Neovim config

-- Autocomplete
vim.opt.autocomplete = true

-- Lines and columns
vim.opt.number = true				                  -- show line number
vim.opt.relativenumber = true			            -- show relative line number
vim.opt.cursorline =  false			              -- highlight cursor line
vim.opt.scrolloff =  10				                -- keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10			              -- keep 10 columns left/right of cursor
vim.opt.wrap = false				                  -- don't wrap lines

-- Indentation
vim.opt.tabstop = 2				                    -- tab width
vim.opt.shiftwidth = 2				                -- indent width
vim.opt.softtabstop = 2				                -- soft tab stop
vim.opt.expandtab = true			                -- use spaces instead of tabs
vim.opt.smartindent = true			              -- smart auto-indenting
vim.opt.autoindent = true			                -- copy indent from current line

-- search settings
vim.opt.ignorecase = true                     -- case insensitive search
vim.opt.smartcase = true                      -- case sensitive if uppercase in search
vim.opt.hlsearch = false                      -- don't highlight search results
vim.opt.incsearch = true                      -- enable incremental search

-- Visual settings
vim.opt.termguicolors = true                  -- enable 24-bit colors
vim.opt.signcolumn = "yes"                     -- don't show sign colum
vim.opt.showmatch = true                      -- highlight matching brackets
vim.opt.showmode = true                       -- show mode in command line

-- File handling
vim.opt.backup = false                        -- don't create backup files
vim.opt.writebackup = false                   -- don't create backup before writing
vim.opt.swapfile = false                      -- don't create swap files
vim.opt.autoread = true                       -- auto reload files changed outside vim
vim.opt.autowrite = false                     -- don't autosave

-- Behavior settings
vim.opt.hidden = true                         -- allow hidden buffers
vim.opt.backspace = "indent,eol,start"        -- better backspace behavior
vim.opt.autochdir = false                     -- don't autochange directory
vim.opt.iskeyword:append("-")                 -- treat dash as part of word
vim.opt.path:append("**")                     -- include subdirectories in search
vim.opt.mouse = "a"                           -- enable mouse support
vim.opt.clipboard:append("unnamedplus")       -- use system clipboard
vim.opt.modifiable = true                     -- allow buffer modification
vim.opt.encoding = "UTF-8"                    -- set enconding

-- Key mappings
vim.g.mapleader = " "

-- Center screen when jumping
vim.keymap.set("n", "n", "nzz", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzz", { desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
vim.keymap.set("n", "gg", "ggzz", { desc = "Go to first line (centered)" })
vim.keymap.set("n", "G", "Gzz", { desc = "Go to last line (centered)" })

-- Splitting and rezising
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Window navigation
vim.keymap.set("n", "<leader>h", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<leader>l", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<leader>j", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<leader>k", "<C-w>k", { desc = "Move to top window" })

-- Move lines up/down
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })

-- Indentation in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Config editing
vim.keymap.set("n", "<leader>rc", ":e ~/.config/nvim/init.lua<CR>", { desc = "Open configuration file" })

-- Copy file path
vim.keymap.set("n", "<leader>pa", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end)

-- Auto-pair "";'';();[];{}
local function map_pair(open, close)
  vim.keymap.set("i", open, open .. close .. "<Left>", { noremap = true })
end
map_pair("(", ")")
map_pair("[", "]")
map_pair("{", "}")
map_pair('"', '"')
map_pair("'", "'")

-- External plugins
vim.pack.add({
  { src = "https://github.com/nvim-tree/nvim-tree.lua" }, -- File tree
  { src = "https://github.com/OXY2DEV/markview.nvim" },   -- Markdown formatting
  { src = "https://github.com/ellisonleao/gruvbox.nvim"}  -- Gruvbox colorscheme
})

-- nvim-tree: File explorer
require("nvim-tree").setup()
-- Auto-close when file explorer is last window
vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local tree_wins = {}
    local floating_wins = {}
    local wins = vim.api.nvim_list_wins()
    for _, w in ipairs(wins) do
      local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
      if bufname:match("NvimTree_") then
        table.insert(tree_wins, w)
      end
      if vim.api.nvim_win_get_config(w).relative ~= "" then
        table.insert(floating_wins, w)
      end
    end
    -- Only close the tree if it's not the only real window left
    if #wins - #floating_wins - #tree_wins >= 1 then
      for _, w in ipairs(tree_wins) do
        vim.api.nvim_win_close(w, true)
      end
    end
  end,
})

vim.keymap.set("n", "<leader>tt", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find file" })                  

-- File type associations
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.shtml"},
  callback = function()
    vim.bo.filetype = "html"
  end,
})

-- gruvbox: Theme
vim.cmd.colorscheme("gruvbox")

-- Transparent background
vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
vim.api.nvim_set_hl(0, "NormalNC", {bg = "none"})
vim.api.nvim_set_hl(0, "EndOfBuffer", {bg = "none"})
vim.api.nvim_set_hl(0, "SignColumn", {bg = "none"})
vim.api.nvim_set_hl(0, "CursorLine", {bg = "none"})
vim.api.nvim_set_hl(0, "StatusLine", {bg = "none"})
vim.api.nvim_set_hl(0, "StatusLineNC", {bg = "none"})
