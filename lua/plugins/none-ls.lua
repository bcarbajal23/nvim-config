return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- Optional: adds extra sources that were moved out of core none-ls
    "nvimtools/none-ls-extras.nvim",
    "jay-babu/mason-null-ls.nvim",
  },
  config = function()
    local null_ls = require("null-ls")

    null_ls.setup({
      sources = {
        -- Formatting
        null_ls.builtins.formatting.stylua,   -- For your Lua config files
        null_ls.builtins.formatting.prettier, -- For HTML/CSS/JS
        null_ls.builtins.formatting.black,    -- For Python

        -- Linting
        require("none-ls.diagnostics.eslint_d"),
        require("none-ls.code_actions.eslint_d"),
        require("none-ls.formatting.eslint_d"),

        -- Code Actions (The "Extra Flair" part)
        null_ls.builtins.code_actions.gitsigns,    -- Git actions in your menu
        null_ls.builtins.code_actions.refactoring, -- Generic refactors
      },
      on_attach = function(client, bufnr)
        if client:supports_method("textDocument/formatting") then
          local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
          vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ bufnr = bufnr })
            end,
          })
        end
      end,
    })

    vim.keymap.set("n", "<leader>gF", function()
      vim.lsp.buf.format({
        filter = function(client)
          return client.name == "null-ls"
        end,
      })
    end, { desc = "Format File" })
  end,
}
