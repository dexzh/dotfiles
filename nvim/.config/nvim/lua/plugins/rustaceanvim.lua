return {
    "mrcjkb/rustaceanvim",
    -- enabled = false,
    version = "*",
    init = function()
        vim.g.rustaceanvim = {
            server = {
                default_settings = {
                    ["rust-analyzer"] = {
                        check = { command = "clippy" },
                        completion = { callable = { snippets = "add_parentheses" } },
                    },
                },
            },
        }
    end,
}
