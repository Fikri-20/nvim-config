return {
  "nvimtools/none-ls.nvim", -- null-ls fork
  dependencies = {
    "williamboman/mason.nvim",
    "jay-babu/mason-null-ls.nvim",
  },
  config = function()
    -- Mason
    require("mason").setup()

    -- Mason-null-ls
    require("mason-null-ls").setup({
      ensure_installed = {
        "stylua",        -- Lua
        "prettier",      -- JS/TS/React/Next/HTML/CSS/Tailwind
        "sql-formatter", -- SQL
        "clang-format",  -- C / C++
      },
      automatic_installation = true,
    })

    -- null-ls
    local null_ls = require("null-ls")
    local formatting = null_ls.builtins.formatting

    null_ls.setup({
      sources = {
        formatting.stylua,        -- Lua
        formatting.prettier,      -- JS/TS/React/Next/HTML/CSS/Tailwind
        formatting.sql_formatter, -- SQL
        formatting.clang_format,  -- C/C++
      },

      -- Autoformat on save
      on_attach = function(client, bufnr)
        if client.supports_method("textDocument/formatting") then
          vim.api.nvim_create_autocmd("BufWritePre", {
            group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true }),
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ bufnr = bufnr })
            end,
          })
        end
      end,
    })
  end,
}

