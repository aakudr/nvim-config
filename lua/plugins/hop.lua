return {
  {
    "smoka7/hop.nvim",
    version = "*",
    opts = {},
    lazy = false,
    enabled = true,
    config = function()
      local hop = require "hop"
      hop.setup { keys = "etovxqpdygfblzhckisuran", multi_windows = true }
      vim.keymap.set("", "<A-,>f", function()
        hop.hint_char1 { current_line_only = false }
      end, { remap = true })
      vim.keymap.set("", "<A-,>t", function()
        hop.hint_char2 { current_line_only = false }
      end, { remap = true })
      vim.keymap.set("", "<A-,>v", function()
        hop.hint_vertical { current_line_only = false }
      end, { remap = true })
      vim.keymap.set("", ",,", function()
        hop.hint_words { current_line_only = false, multi_windows = true }
      end, { remap = true })
      vim.keymap.set("", ",.", function()
        hop.hint_camel_case { current_line_only = false, multi_windows = true }
      end, { remap = true })
    end,
  },
}
