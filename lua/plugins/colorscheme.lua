-- colorscheme.lua
return {
    {
        "vague-theme/vague.nvim",
        lazy = false,
        priority = 1000,
        config = function()
              vim.cmd("colorscheme vague")
--            vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#7f849c" })
--            vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#7f849c" })
--            vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#7f849c" })
--            -- Hover window (used by `K`)
--            vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#cdd6f4", bg = "#1e1e2e" })
--            vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#7f849c" })
--
--            -- Completion menu border (nvim-cmp)
--            vim.api.nvim_set_hl(0, "CmpBorder", { fg = "#7f849c" })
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
