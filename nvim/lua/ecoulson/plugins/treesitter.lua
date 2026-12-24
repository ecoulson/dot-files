-- nvim-treesitter `main` branch (the old `master` branch is frozen and
-- doesn't support current Neovim). Requires the `tree-sitter` CLI.
local parsers = { "c", "lua", "vim", "vimdoc", "query", "javascript", "typescript", "rust" }

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install(parsers)

        -- Treesitter highlighting for any buffer that has a parser installed
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("ecoulson_treesitter", { clear = true }),
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
