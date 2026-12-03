return {
    'neovim/nvim-lspconfig',
    dependencies = {
        {'williamboman/mason.nvim'},
        {'williamboman/mason-lspconfig.nvim'},
        {'hrsh7th/cmp-nvim-lsp'},
        {'hrsh7th/nvim-cmp'},
        {'hrsh7th/cmp-nvim-lua'},
        {'hrsh7th/cmp-nvim-lsp-signature-help'},
        {'hrsh7th/cmp-vsnip'},
        {'hrsh7th/cmp-path'},
        {'hrsh7th/cmp-calc'},
        {'hrsh7th/cmp-buffer'},
        {'hrsh7th/vim-vsnip'},
        {'nvimdev/lspsaga.nvim'},
        {'L3MON4D3/LuaSnip'},
        {'mfussenegger/nvim-dap'},
        {'mfussenegger/nvim-dap-python'},
    },
    config = function()
        ---
        -- LSP setup
        ---

        local capabilities = require('cmp_nvim_lsp').default_capabilities()

        vim.lsp.config('*', {
            capabilities = capabilities,
        })

        vim.api.nvim_create_autocmd('LspAttach', {
            callback = function(event)
                local function opts(desc)
                    return { buffer = event.buf, desc = desc }
                end

                vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts('LSP hover'))
                vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts('Go to definition'))
                vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts('Go to declaration'))
                vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts('Go to implementation'))
                vim.keymap.set('n', 'go', vim.lsp.buf.type_definition, opts('Go to type definition'))
                vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts('Find references'))
                vim.keymap.set('n', 'gs', vim.lsp.buf.signature_help, opts('Signature help'))
                vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, opts('Rename symbol'))
                vim.keymap.set({'n', 'x'}, '<F3>', function()
                    vim.lsp.buf.format({ async = true })
                end, opts('Format buffer'))
                vim.keymap.set('n', '<F4>', vim.lsp.buf.code_action, opts('Code action'))
            end,
        })

        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { 'vim' },
                    },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file('', true),
                    },
                },
            },
        })

        vim.lsp.config('basedpyright', {
            settings = {
                basedpyright = {
                    typeCheckingMode = 'standard',
                },
            },
        })

        vim.lsp.config('pylsp', {
            settings = {
                pylsp = {
                    plugins = {
                        black = { enabled = true },
                        autopep8 = { enabled = false },
                        yapf = { enabled = false },
                        pylint = { enabled = true, executable = 'pylint' },
                        ruff = { enabled = false },
                        pyflakes = { enabled = false },
                        pycodestyle = { enabled = false },
                        pylsp_mypy = {
                            enabled = true,
                            report_progress = true,
                            live_mode = false,
                        },
                        jedi_completion = { fuzzy = true },
                        foo = { fuzzy = true },
                        rope = { enabled = true },
                        isort = { enabled = true },
                    },
                },
            },
            flags = {
                debounce_text_changes = 200,
            },
        })

        vim.lsp.config('purescriptls', {
            settings = {
                purescript = {
                    formatter = 'purs-tidy',
                },
            },
        })

        require('mason').setup({})
        require('mason-lspconfig').setup({
            automatic_enable = {
                exclude = {
                    'jdtls',
                    'rust_analyzer',
                },
            },
        })

        require('dap-python').setup('uv')

        ---
        -- Autocompletion config
        ---
        local cmp = require('cmp')

        cmp.setup({
            preselect = 'item',
            completion = {
                completeopt = 'menu,menuone,noinsert'
            },
            mapping = cmp.mapping.preset.insert({
                -- `Enter` key to confirm completion
                ['<CR>'] = cmp.mapping.confirm({select = true}),

                -- Ctrl+Space to trigger completion menu
                ['<C-Space>'] = cmp.mapping.complete(),

                -- Navigate between snippet placeholder
                ['<C-f>'] = cmp.mapping(function(fallback)
                    if require('luasnip').jumpable(1) then
                        require('luasnip').jump(1)
                    else
                        fallback()
                    end
                end, { 'i', 's' }),
                ['<C-b>'] = cmp.mapping(function(fallback)
                    if require('luasnip').jumpable(-1) then
                        require('luasnip').jump(-1)
                    else
                        fallback()
                    end
                end, { 'i', 's' }),

                -- Scroll up and down in the completion documentation
                ['<C-u>'] = cmp.mapping.scroll_docs(-4),
                ['<C-d>'] = cmp.mapping.scroll_docs(4),
            }),
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body)
                end,
            },
            sources = {
                { name = 'path' },                              -- file paths
                { name = 'nvim_lsp', keyword_length = 3 },      -- from language server
                { name = 'nvim_lsp_signature_help'},            -- display function signatures with current parameter emphasized
                { name = 'nvim_lua', keyword_length = 2},       -- complete neovim's Lua runtime API such vim.lsp.*
                { name = 'buffer', keyword_length = 2 },        -- source current buffer
                { name = 'vsnip', keyword_length = 2 },         -- nvim-cmp source for vim-vsnip
                { name = 'calc' },                              -- source for math calculation
            },
            window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
            },
            formatting = {
                fields = {'menu', 'abbr', 'kind'},
                format = function(entry, item)
                    local menu_icon ={
                        nvim_lsp = 'λ',
                        vsnip = '⋗',
                        buffer = 'Ω',
                        path = '🖫',
                        calc = '🖩',
                    }
                    item.menu = menu_icon[entry.source.name]
                    return item
                end,
            },
        })
    end
}
