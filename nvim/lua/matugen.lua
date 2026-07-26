 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#13121c',
    base01 = '#1f1e29',
    base02 = '#2a2934',
    base03 = '#918ea5',
    base04 = '#c7c4dc',
    base05 = '#e4e0ef',
    base06 = '#e4e0ef',
    base07 = '#e4e0ef',
    base08 = '#ffb4ab',
    base09 = '#c4c0ff',
    base0A = '#93cdf6',
    base0B = '#85cfff',
    base0C = '#c4c0ff',
    base0D = '#85cfff',
    base0E = '#93cdf6',
    base0F = '#93000a',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#e4e0ef',          bg = '#13121c' })
  hi('TelescopeBorder',         { fg = '#918ea5',             bg = '#13121c' })
  hi('TelescopePromptNormal',   { fg = '#e4e0ef',          bg = '#13121c' })
  hi('TelescopePromptBorder',   { fg = '#918ea5',             bg = '#13121c' })
  hi('TelescopePromptPrefix',   { fg = '#85cfff',             bg = '#13121c' })
  hi('TelescopePromptCounter',  { fg = '#c7c4dc',  bg = '#13121c' })
  hi('TelescopePromptTitle',    { fg = '#13121c',             bg = '#85cfff' })
  hi('TelescopePreviewTitle',   { fg = '#13121c',             bg = '#93cdf6' })
  hi('TelescopeResultsTitle',   { fg = '#13121c',             bg = '#c4c0ff' })
  hi('TelescopeSelection',      { fg = '#e4e0ef',          bg = '#2a2934' })
  hi('TelescopeSelectionCaret', { fg = '#85cfff',             bg = '#2a2934' })
  hi('TelescopeMatching',       { fg = '#85cfff',             bold = true })
end

 -- Register a signal handler for SIGUSR1 (matugen updates)
 local signal = vim.uv.new_signal()
 signal:start(
   'sigusr1',
   vim.schedule_wrap(function()
     package.loaded['matugen'] = nil
     require('matugen').setup()
   end)
 )

 return M
