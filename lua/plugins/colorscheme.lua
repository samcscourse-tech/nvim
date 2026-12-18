return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = false,
        priority = 1000,

        opts = {
            flavour = "macchiato",
        },

        init = function()
            vim.cmd.colorscheme("catppuccin-nvim")
        end,
    },
}
