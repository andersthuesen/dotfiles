return {
  'nvim-telescope/telescope.nvim', 
  tag = '0.1.8',
  dependencies = { 
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
  },
  config = function()
    local telescope = require('telescope')
    telescope.setup {
      defaults = {
        -- Default configuration for telescope
        prompt_prefix = " ",
        selection_caret = " ",
        path_display = { "smart" },
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        }
      }
    }
    
    -- Load extensions
    telescope.load_extension('fzf')
    
    -- Keymaps
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Find text in files' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Find buffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Find help' })
    vim.keymap.set('n', '<leader>fs', builtin.grep_string, { desc = 'Find string under cursor' })
    vim.keymap.set('n', '<leader>fw', function()
      builtin.live_grep({ grep_open_files = true, prompt_title = 'Live Grep in Open Files' })
    end, { desc = 'Find in open files' })
    vim.keymap.set('n', '<leader>ft', builtin.treesitter, { desc = 'Find symbols via treesitter' })
  end
}

