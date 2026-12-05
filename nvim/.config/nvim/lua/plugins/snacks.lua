return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        bigfile = { enabled = true },
        animate = { fps = 165 },
        scroll = {
            enabled = true,
            animate = {
                duration = { step = 10, total = 90 },
                easing = "outQuad",
            },
            animate_repeat = {
                delay = 110,
                duration = { step = 6, total = 40 },
                easing = "linear",
            },
        },
        indent = { enabled = false },
        input = { enabled = true },
        -- quickfile = { enabled = true },
        -- scope = { enabled = true },
        -- statuscolumn = { enabled = true },
        toggle = { notify = false },
    },
    init = function()
        vim.api.nvim_create_autocmd("User", {
            pattern = "VeryLazy",
            callback = function()
                Snacks.toggle.animate():map("<leader>a")
                Snacks.toggle.indent():map("<leader>i")
            end,
        })
    end,
}
