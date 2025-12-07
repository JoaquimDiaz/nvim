-- lsp.lua
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

return {
    {
        'neovim/nvim-lspconfig',
        config = function()
            vim.lsp.config("lua_ls", {
                settings = { Lua = { diagnostics = { globals = { "vim" }, }}},
                capabilities = capabilities,
            })
            vim.lsp.enable("lua_ls")

            -- PYTHON
            vim.lsp.config("basedpyright", {
                capabilities = capabilities,
                settings = {
                    basedpyright = {
                        analysis = {
                            diagnosticMode = 'openFilesOnly',
                            typeCheckingMode = 'basic',
                            useLibraryCodeForTypes = true,
                            diagnosticSeverityOverrides = {
                                autoSearchPaths = true,
                            },
                        },
                    },
                },
            })
            vim.lsp.enable("basedpyright")

            vim.lsp.config("nil_ls", {capabilities = capabilities})
            vim.lsp.enable("nil_ls")

            vim.lsp.config("clangd", {capabilities = capabilities})
            vim.lsp.enable("clangd")

            vim.lsp.config("tsserver", {capabilities = capabilities})
            vim.lsp.enable("tsserver")
        end,
    },
}
