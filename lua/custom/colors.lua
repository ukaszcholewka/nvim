require("catppuccin").setup({
    flavor = "mocha",
    transparent_background = true
})

function ColorMyPencils(color)
    color = color or "rose-pine"
    vim.cmd.colorscheme(color)
    -- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

    local groups = {
        "Normal",
        "NormalNC",       -- Background for inactive splits
        "NormalFloat",    -- Floating windows
        "SignColumn",     -- The gutter where Git/line numbers are
        "StatusLine",     -- The status bar
        "StatusLineNC",   -- Status bar of inactive splits
        "WinSeparator",   -- The vertical/horizontal lines between splits
        "EndOfBuffer",    -- The '~' at the end of files
    }

    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
    end
end
ColorMyPencils("cyberdream")



