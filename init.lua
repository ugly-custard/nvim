vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.lazy")
-- After lazy: the cursor restore needs filetype detection, which lazy enables.
require("config.autocmds")
