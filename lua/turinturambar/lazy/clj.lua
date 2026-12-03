return {
    "Olical/conjure",
    dependencies = {
        "clojure-vim/vim-jack-in",
        "tpope/vim-dispatch",
        "radenling/vim-dispatch-neovim",
        "julienvincent/nvim-paredit",
        "PaterJason/cmp-conjure",
    },
    ft = { "clojure", "racket", "scheme" },
    init = function()
        vim.g["conjure#debug"] = true
        vim.g["conjure#filetypes"] = { "clojure", "racket", "scheme" }
    end,
    config = function()
        require("nvim-paredit").setup()

        local ok, cmp = pcall(require, "cmp")
        if ok then
            cmp.setup.filetype({ "clojure", "racket", "scheme" }, {
                sources = cmp.config.sources({
                    { name = "conjure" },
                }, cmp.get_config().sources),
            })
        end
    end
}
