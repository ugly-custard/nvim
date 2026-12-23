return {
  "brenoprata10/nvim-highlight-colors",
  enabled = require("config.profile").full,
  event = { "BufReadPost", "BufNewFile" },
  -- The built-in vim.lsp.document_color is disabled in completion/lsp.lua
  -- so CSS/tailwind colors aren't highlighted twice.
  opts = {
    render = "virtual",
    enable_tailwind = true,
    -- Column lookup is quadratic: long lines freeze the UI.
    exclude_buffer = function(buf)
      for _, win in ipairs(vim.fn.win_findbuf(buf)) do
        local top = math.max(vim.fn.line("w0", win) - 3, 0)
        local bottom = top + vim.api.nvim_win_get_height(win) + 4
        for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, top, bottom, false)) do
          if #line > 2000 then
            return true
          end
        end
      end
      return false
    end,
  },
}
