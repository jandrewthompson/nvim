vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Open netrw" })

vim.keymap.set("n", "<leader>to", vim.cmd.NvimTreeOpen, { desc = "Open file tree" })
vim.keymap.set("n", "<leader>tt", vim.cmd.NvimTreeToggle, { desc = "Toggle file tree" })

vim.keymap.set("n", "<leader>b", ":ls<cr>:b<space>", { desc = "Switch buffer" })

vim.keymap.set("i", "<C-d>", '<C-R>=strftime("%Y-%m-%d")<CR>', {noremap = true, silent = true, desc = "Insert Date"})
vim.keymap.set("n", "<C-d>", function()
     vim.api.nvim_put({ os.date("%Y-%m-%d") }, "c", true, true)
 end, { noremap = true, silent = true, desc = "Insert Date" }
)

