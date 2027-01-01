vim.diagnostic.config({
    severity_sort = true,
    signs = false,
    -- virtual_text = true,
})

-- enable inlay hints by default
vim.lsp.inlay_hint.enable(true)

vim.keymap.set(
    { "n", "x" },
    "<leader>h",
    function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end,
    { desc = "toggle LSP inlay hints" }
)
vim.keymap.set(
    { "n", "x" },
    "<leader>d",
    function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end,
    { desc = "toggle LSP diagnostics" }
)

-- ( K, [d, ]d, grr, gri, gra, grn, grt ) are built-in
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "LSP goto definition" })
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "floating LSP diagnostic window" })
-- vim.keymap.set("n", "gq", vim.diagnostic.setqflist, { desc = "LSP diagnostics list" })

-- rust-analyzer is enabled by rustaceanvim
vim.lsp.enable({
    "lua_ls",
    "ruff",
    "ty",
    -- "rust_glancer",
    -- "clangd",
    -- "gopls",
})
vim.lsp.config("rust_glancer", {
    init_options = {
        diagnostics = {
            onSave = true,
            onStartup = true,
            command = "clippy",
        },
    },
    capabilities = {
        experimental = { serverStatusNotification = true },
    },
    handlers = {
        ["experimental/serverStatus"] = function(_, result, ctx)
            if not result.quiescent then return end

            local client = vim.lsp.get_client_by_id(ctx.client_id)
            if not client then return end

            for bufnr in pairs(client.attached_buffers) do
                if vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }) then
                    vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
                    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end
            end
        end,
    },
})
