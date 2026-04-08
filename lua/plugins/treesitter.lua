return {
   "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate", -- Automatically updates parsers when you update the plugin
  config = function()
    local configs = require("nvim-treesitter")

    configs.setup({
      -- Add the languages you use most here
      ensure_installed = { 
        "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
        "bash", "zsh", "python", "javascript", "typescript", "html", "css", "c",
        "json"
      },
      
      auto_install = true,

      highlight = {
        enable = true, 
        additional_vim_regex_highlighting = false,
      },
      
      indent = { 
        enable = true 
      },
      
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<Leader>ss", -- Start selecting based on nodes
          node_incremental = "<Leader>si",
          scope_incremental = "<Leader>sc",
          node_decremental = "<Leader>sd",
        },
      },
    })
  end,
}
