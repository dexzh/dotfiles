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
        -- indent = { enabled = true },
        input = { enabled = true },
        scope = { enabled = true },
        toggle = { notify = false },
    },
    init = function()
        vim.api.nvim_create_autocmd("User", {
            pattern = "VeryLazy",
            callback = function()
                local snacks = require("snacks")
                snacks.toggle.animate():map("<leader>a")
                -- snacks.toggle.indent():map("<leader>i")
            end,
        })

        package.loaded["snacks.image"] = {
            setup = function() end,
            supports = function() return false end,
            supports_file = function() return false end,
            supports_terminal = function() return false end,
            buf = { attach = function() end },
            doc = { attach = function() end },
        }
        package.loaded["snacks.image.buf"] = { attach = function() end }
    end,
}
