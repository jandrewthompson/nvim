return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim"
    },

    config = function()
        require("telescope").setup({})

        local builtin = require("telescope.builtin")
        vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
        vim.keymap.set("n", "<leader>pg", builtin.git_files, { desc = "Find git files" })
        vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Find buffers" })
        vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Find git files" })
        vim.keymap.set("n", "<leader>pws", function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end, { desc = "Search word under cursor" })
        vim.keymap.set("n", "<leader>pWs", function()
            local word = vim.fn.expand("<cWORD>")
            builtin.grep_string({ search = word })
        end, { desc = "Search WORD under cursor" })
        vim.keymap.set("n", "<leader>ps", function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end, { desc = "Search string" })
        vim.keymap.set("n", "<leader>vh", builtin.help_tags, { desc = "Find help tags" })

        vim.keymap.set("n", "<leader>pe", function()
            require("telescope").load_extension("rest")
            require("telescope").extensions.rest.select_env()
        end, { desc = "Select REST env" })
    end
}
