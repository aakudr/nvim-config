-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
local snacks = require("snacks")

-- telescope
--[[
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "telescope live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "telescope find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "telescope help page" })
map("n", "<leader>ma", "<cmd>Telescope marks<CR>", { desc = "telescope find marks" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "telescope find oldfiles" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "telescope find in current buffer" })
map("n", "<leader>cm", "<cmd>Telescope git_commits<CR>", { desc = "telescope git commits" })
map("n", "<leader>gt", "<cmd>Telescope git_status<CR>", { desc = "telescope git status" })
map("n", "<leader>pt", "<cmd>Telescope terms<CR>", { desc = "telescope pick hidden ter m" })
]]

--[[
map("n", "<leader>fw", function ()
  snacks.grep
end, { desc = "telescope live grep" })
]]

-- terminal toggle
local term = require("config.term")

-- Map Alt-I in normal, visual, insert and terminal modes to toggle ToggleTerm command
map("n", "<A-i>", "<cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal" })
map("v", "<A-i>", "<Esc><cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal" })
map("i", "<A-i>", "<Esc><cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal", noremap = true })
map("t", "<A-i>", "<C-\\><C-n><cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal" })
