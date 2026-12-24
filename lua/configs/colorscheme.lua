-- Neovim's built-in Catppuccin (Latte or Mocha, following 'background'),
-- with a transparent background so the terminal shows through.
local transparent = {
    "Normal", "NormalNC", "NormalFloat", "FloatBorder", "FloatTitle",
    "SignColumn", "FoldColumn", "LineNr", "CursorLineNr", "EndOfBuffer",
}

-- Change some attributes of a highlight group and keep the rest
local function override(group, values)
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    vim.api.nvim_set_hl(0, group, vim.tbl_extend("force", hl, values))
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("my-colorscheme", { clear = true }),
    pattern = "catppuccin",
    callback = function()
        for _, group in ipairs(transparent) do
            override(group, { bg = "NONE", ctermbg = "NONE" })
        end
        if vim.o.background == "dark" then
            override("LineNr", { fg = "#9399b2" }) -- brighter line numbers
        end
    end,
})

vim.cmd.colorscheme("catppuccin")
