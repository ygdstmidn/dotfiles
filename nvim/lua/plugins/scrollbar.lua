return {
    "petertriho/nvim-scrollbar",
    dependencies = {
        "lewis6991/gitsigns.nvim",
    },
    event = "VeryLazy",
    opts = {
        exclude = {
            filetypes = {
                "no-neck-pain",
            },
        },
        providers = {
            gitsigns = true,
        },
    },
}
