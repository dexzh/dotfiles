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
        debug = {
            enabled = false,
            -- show_scores = true,
            show_file_info = {
                file_info = true, -- size, type, git status, frecency
                score_breakdown = true, -- total + match type, bonuses, modifiers, penalty
                -- modified + accessed timestamps; pass a table to hide individual rows:
                --   timings = { modified = false, accessed = true }
                timings = true,
                full_path = false, -- relative path at the bottom (wraps if too long)
            },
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
