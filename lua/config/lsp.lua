-- LSP keymaps
vim.keymap.set("n", "K", vim.lsp.buf.hover, { silent = true })          -- docs under cursor
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { silent = true })    -- go to definition
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { silent = true })   -- go to declaration
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { silent = true })-- go to implementation
vim.keymap.set("n", "gr", vim.lsp.buf.references, { silent = true })    -- list references

vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { silent = true }) -- rename symbol
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { silent = true }) -- code actions

-- diagnostics navigation
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { silent = true })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { silent = true })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { silent = true })

