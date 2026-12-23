local opt = vim.opt

opt.title = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.breakindent = true

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.cursorlineopt = "number"
opt.colorcolumn = "100"

opt.showmode = false
opt.synmaxcol = 500
opt.winblend = 10
opt.pumblend = 10
opt.pumheight = 15
opt.winborder = "rounded"

opt.undofile = true
opt.confirm = true

opt.ignorecase = true
opt.smartcase = true
opt.infercase = true

opt.updatetime = 200
opt.timeoutlen = 400

opt.splitbelow = true
opt.splitright = true

opt.scrolloff = 10
opt.sidescrolloff = 10
opt.linebreak = true
opt.whichwrap = "bs<>[]hl"

opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- nvim-origami picks the fold method per window: LSP, treesitter, then indent.
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldcolumn = "auto:1"
opt.fillchars = { foldopen = "", foldclose = "", foldsep = " ", fold = " ", foldinner = " " }

opt.wildignore:append({ ".git", "*/node_modules/*" })
opt.shortmess:append("mr")

-- SSH: the clipboard goes through the terminal (OSC 52).
if vim.env.SSH_CONNECTION then
  vim.g.clipboard = "osc52"
else
  -- Deferred: provider detection costs ~4ms at startup.
  vim.schedule(function()
    opt.clipboard = "unnamedplus"
  end)
end
