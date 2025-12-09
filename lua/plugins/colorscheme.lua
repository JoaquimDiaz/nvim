-- colorscheme.lua
return {
    {
        "vague-theme/vague.nvim",
        lazy = false,
        priority = 1000,
        config = function()
              vim.cmd("colorscheme vague")
        end
    },
--    {
--        "catppuccin/nvim",
--        name = "catppuccin",
--        priority = 1000,
--        config = function()
--            vim.cmd("colorscheme catppuccin")
--        end
--    },
--    {
--      "folke/tokyonight.nvim",
--      lazy = false,
--      priority = 1000,
--      opts = {},
--      config = function()
--          vim.cmd("colorscheme tokyonight-night")
--      end
--    }
}
