local M = {
    "Asif-Iqbal-Gazi/penline.nvim",

    keys = {
        { "<leader>tv", function() require("penline").toggle() end, desc = "Toggle Draw Mode" },
    },
}

return M
