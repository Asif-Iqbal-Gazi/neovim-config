local M = {
    "nvim-treesitter/nvim-treesitter",
    branch = "main", -- the rewrite; master is frozen. Requires Nvim 0.12+
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSInstall", "TSUpdate", "TSUninstall" }, -- main-branch commands
    build = ":TSUpdate",
}

-- [[ Configure Treesitter ]] See `:help nvim-treesitter`
-- On the `main` branch there is no `setup{ highlight/indent/... }` table:
-- parsers are installed via install(), and highlighting/indent are enabled
-- per-buffer through a FileType autocommand.
local ensure_installed = {
    "c",
    "cpp",
    "lua",
    "vim",
    "vimdoc",
    "html",
    "css",
    "bash",
    "json",
    "java",
    "javascript",
    "python",
    "markdown",
    "markdown_inline",
    "typescript",
    "tsx",
    "yaml",
    "toml",
    "go",
}

-- Parsers are compiled with the `tree-sitter` command, which on a first launch
-- Mason may still be downloading. Run `install` once the command exists.
local function when_cli_ready(install)
    if vim.fn.executable("tree-sitter") == 1 then return install() end
    require("mason-registry"):on("package:install:success", vim.schedule_wrap(function(pkg)
        if pkg.name == "tree-sitter-cli" then install() end
    end))
end

function M.config()
    -- Enable treesitter highlighting + indentation for a buffer.
    local function ts_attach(buf)
        -- start() errors if no parser is available yet; ignore until installed.
        if pcall(vim.treesitter.start, buf) then
            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end

    vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("my-treesitter", { clear = true }),
        callback = function(ev) ts_attach(ev.buf) end,
    })

    local function attach_loaded()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.api.nvim_buf_is_loaded(buf) then ts_attach(buf) end
        end
    end

    -- Install the parsers we care about (async, no-op if present), then
    -- highlight buffers that were opened before their parser existed.
    when_cli_ready(function()
        require("nvim-treesitter").install(ensure_installed):await(vim.schedule_wrap(attach_loaded))
    end)

    -- A buffer already open when this plugin lazy-loads won't fire a fresh
    -- FileType event, so attach to any loaded buffers now.
    attach_loaded()
end

return M
