
return {
  'morhetz/gruvbox',
  lazy = false,       -- load immediately at startup
  priority = 1000,    -- make sure it loads before other plugins
  config = function()
    vim.cmd("colorscheme gruvbox")
  end
}

