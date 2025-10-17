local Terminal = require("toggleterm.terminal").Terminal

local float_term = Terminal:new({
  cmd = vim.o.shell,
  hidden = true,
  direction = "float",
  close_on_exit = true,
  float_opts = { border = "single" },
})

local M = {}

function M.toggle()
  float_term:toggle()
end

return M
