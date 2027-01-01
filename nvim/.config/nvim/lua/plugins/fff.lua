return {
    "dmtrKovalenko/fff",
    build = function()
        -- downloads a prebuilt binary or falls back to cargo build
        require("fff.download").download_or_build_binary()
    end,
    lazy = false, -- the plugin lazy-initialises itself
    opts = {
        prompt = "$ ",
        prompt_vim_mode = true,
        wrap_around = true,
        layout = {
            prompt_position = "top",
            border = "single",
        },
        keymaps = {
            move_up = { "<Up>", "<C-p>", "<C-k>" },
            move_down = { "<Down>", "<C-n>", "<C-j>" },
        },
    },
    keys = {
        { "<leader>f", function() require("fff").find_files() end, desc = "FFFind files" },
        { "<leader>g", function() require("fff").live_grep() end, desc = "LiFFFe grep" },
        {
            "<leader>z",
            function() require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } }) end,
            desc = "Live fffuzy grep",
        },
        {
            "<leader>w",
            function() require("fff").live_grep_under_cursor() end,
            mode = { "n", "x" },
            desc = "Search current word / selection",
        },
    },
}
