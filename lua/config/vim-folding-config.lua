local api = vim.api

local M = {}

function M.nvim_create_augroups(definitions)
  for group_name, definition in pairs(definitions) do
    local group = api.nvim_create_augroup(group_name, { clear = true })

    for _, def in ipairs(definition) do
      local events = type(def[1]) == "string" and vim.split(def[1], ",") or def[1]
      api.nvim_create_autocmd(events, {
        group = group,
        pattern = def[2],
        command = def[3],
      })
    end
  end
end

local autoCommands = {
  -- added "timeout" so that the command will run  AFTER treesitter
  -- hass been loaded and has time to open the folded code
  open_folds = {
    { "BufReadPost,FileReadPost", "*", [[lua vim.schedule(function() vim.cmd("normal zR") end)]] }
  }
}

M.nvim_create_augroups(autoCommands)
return M
