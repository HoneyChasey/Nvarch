-- Minimal statusline inspired by jakmaz/dotfiles

-- Time when Neovim was opened, used to show the coding session duration
local start_time = os.time()

require('lualine').setup {
  options = {
    theme = 'auto',
    component_separators = '',
    section_separators = '',
    globalstatus = true,
    disabled_filetypes = { statusline = { 'dashboard'} },
    disabled_buftypes = { 'terminal' },
  },

  sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {
      -- LSP status (dimmed when no client is attached)
      {
        function() return '󰒋' end,
        color = function()
          if #vim.lsp.get_clients { bufnr = 0 } > 0 then return nil end
          return 'Comment'
        end,
      },

      {
        function() return '✓' end,
        cond = function() return #vim.diagnostic.get(0) == 0 end,
      },
      'diagnostics',
      'branch',
      'diff',
    },
    lualine_x = {
      -- Coding session duration
      {
        function()
          local secs = os.time() - start_time
          return string.format('󱑆 %dh%02dm', math.floor(secs / 3600), math.floor(secs % 3600 / 60))
        end,
      },
      -- line:column
      { function() return vim.fn.line('.') .. ':' .. vim.fn.charcol('.') end },
      { 'filetype', icons_enabled = false },
      -- Current Vim mode (NORMAL, INSERT, VISUAL...)
      { 'mode', fmt = function(str) return '-- ' .. str .. ' --' end },
    },
    lualine_y = {},
    lualine_z = {},
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },

  -- Buffer list at the top of the screen (replaces bufferline.nvim)
  tabline = {
    lualine_a = {
      {
        'buffers',
        show_filename_only = true,
        symbols = { modified = ' ●', alternate_file = '', directory = '' },
      },
    },
    lualine_z = { 'tabs' },
  },
}
