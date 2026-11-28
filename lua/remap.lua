vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>e", vim.cmd.Oil, { desc = "Open file [E]xplorer" })

vim.keymap.set("n", "<leader>gm", function()
    vim.cmd.Merginal()
    vim.cmd.only()
end)

vim.keymap.set("n", "<leader>gs", function()
    vim.cmd.Git()
    vim.cmd.only()
end)

vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("i", "{<CR>", "{<CR>}<Esc>O", { noremap = true })

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
vim.keymap.set("n", "<leader>o", vim.diagnostic.open_float, { desc = "Open diagnostic float" })

vim.keymap.set("n", "<leader>n", function()
  vim.cmd("edit " .. vim.fn.stdpath("data") .. "/notes.md")
end, { desc = "Open scratch file" })
