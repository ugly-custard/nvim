local parsers = {
  "bash",
  "diff",
  "dockerfile",
  "fish",
  "gitignore",
  "ini",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "toml",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

if require("config.profile").full then
  vim.list_extend(parsers, {
    "c",
    "cpp",
    "css",
    "csv",
    "d",
    "desktop",
    "go",
    "html",
    "hyprlang",
    "javascript",
    "python",
    "qmljs",
    "tsx",
    "typescript",
  })
end

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- doesn't support lazy-loading
  build = ":TSUpdate",
  config = function()
    -- Async; skips parsers that are already installed.
    require("nvim-treesitter").install(parsers)
  end,
}
