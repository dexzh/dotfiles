return {
    "lewis6991/gitsigns.nvim",
    event = "VeryLazy",
    opts = {
        -- signcolumn = false,
        signs = {
            add = { text = "▎" },
            change = { text = "▎" },
            delete = { text = "▁" },
            topdelete = { text = "‾" },
            changedelete = { text = "▎" },
            untracked = { text = "┆" },
        },
        signs_staged = {
            add = { text = "▎" },
            change = { text = "▎" },
            delete = { text = "▁" },
            topdelete = { text = "‾" },
            changedelete = { text = "▎" },
            untracked = { text = "┆" },
        },
    },
    keys = {
        { "<leader>G", "<cmd>Gitsigns toggle_signs<cr>", desc = "Toggle GitSigns" },
    },
}
