local opt = vim.opt

opt.relativenumber = false
opt.number = true

--tabs & indent
opt.tabstop = 5
opt.shiftwidth = 5
opt.expandtab = true
opt.autoindent = true

--research
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true

--Cursor
opt.guicursor = 
     "n:ver25," ..
     "i:ver25," ..
     "v:ver25," ..
     "c:hor20," ..
     "a:blinkwait700-blinkoff400-blinkon250"

--cursor line
opt.cursorline = true

-- appearance
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

--return
opt.backspace = "indent,eol,start"

--paper clip
opt.clipboard = "unnamedplus"

--window split
opt.splitright = true
opt.splitbelow = true

opt.swapfile = false

opt.undofile = true

opt.iskeyword:append("-")

--special character
opt.list = true
opt.listchars:append({ nbsp = "␣",trail = "•",precedes = "«",extends = "»",tab = "> "})
