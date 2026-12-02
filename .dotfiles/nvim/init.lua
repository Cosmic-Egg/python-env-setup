local option = vim.opt
local keymap = vim.keymap
local lsp = vim.lsp
vim.g.mapleader = " "

-- Register dependencies before applying the colorscheme or configuring plugins.
vim.pack.add({
  { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/sainnhe/everforest',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/folke/todo-comments.nvim',
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/ibhagwan/fzf-lua',
  'https://github.com/ojroques/vim-oscyank',
  'https://github.com/Vigemus/iron.nvim',
}, { confirm = false })

-- Options --
option.number = true
option.relativenumber = true
option.scrolloff = 10
option.ignorecase = true
option.smartcase = true
-- option.inccommand = 'split' -- opens command action preview in temp split 
option.signcolumn = 'yes'
option.tabstop = 4
option.shiftwidth = 4
vim.cmd.colorscheme('catppuccin')
-- vim.api.nvim_set_hl(0, 'NormalFloat', { link = 'Normal' })
vim.api.nvim_set_hl(0, 'NormalFloat', { bg = '#302b40' })
vim.api.nvim_set_hl(0, 'FloatBorder', { fg = '#8b7bb5', bg = '#302b40' })
option.winborder = 'rounded'
-- vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
-- vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })

-- Keymaps --
keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
keymap.set('n', '<leader>y', '<Plug>OSCYankOperator')
keymap.set('v', '<leader>y', '<Plug>OSCYankVisual')

keymap.set({ "n", "x" }, "gs", "^", {desc = "Go to first non-blank",})

keymap.set({ "n", "x" }, "gl", "$", {desc = "Go to end of line",})

keymap.set({ "n", "x" }, "gh", "0", {desc = "Go to end of line",})

keymap.set("n", "ge", "G", {desc = "Go to end of file",})

keymap.set("n", "<leader>e", vim.diagnostic.open_float, {desc = "Show diagnostic",})
keymap.set('n', '<leader>k', vim.lsp.buf.hover, { desc = 'LSP hover documentation' })

keymap.set('n', '<leader>ff', function() require('fzf-lua').files() end, { desc = 'Find files' })
keymap.set('n', '<leader>fg', function() require('fzf-lua').live_grep() end, { desc = 'Live grep' })
keymap.set('n', '<leader>fb', function() require('fzf-lua').buffers() end, { desc = 'Find buffers' })
keymap.set('n', '<leader>fh', function() require('fzf-lua').helptags() end, { desc = 'Find help' })
keymap.set('n', '<leader>fk', function() require('fzf-lua').keymaps() end, { desc = 'Find keymaps' })
keymap.set('n', '<leader>fc', function() require('fzf-lua').commands() end, { desc = 'Find commands' })
keymap.set('n', '<leader>fd', function() require('fzf-lua').diagnostics_document() end, { desc = 'Diagnostics' })
keymap.set('n', '<leader>fw', function() require('fzf-lua').grep_cword() end, { desc = 'Search word' })
keymap.set('n', '<leader>fs', function() require('fzf-lua').lsp_document_symbols() end, { desc = 'Search symbols' })
-- keymap.set('n', '<leader>sf', function() require('fzf-lua').files() end, { desc = 'Find files' })
-- keymap.set('n', '<leader>sw', function() require('fzf-lua').live_grep() end, { desc = 'Live grep' })
-- keymap.set('n', '<leader>sb', function() require('fzf-lua').buffers() end, { desc = 'Find buffers' })
keymap.set('n', 'grr', function() require('fzf-lua').lsp_references() end, { desc = 'LSP references' })
keymap.set('n', 'grd', function() require('fzf-lua').lsp_definitions() end, { desc = 'LSP definitions' })

-- keymap.set("n", "<leader>sf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
-- keymap.set("n", "<leader>sw", function() MiniPick.builtin.grep({pattern = vim.fn.expand("<cword>")  }) end, { desc = "Grep word/Search word" })
--
-- keymap.set("n", "<leader>sg", function() MiniPick.builtin.grep_live({  }) end, { desc = "Grep" })
-- keymap.set("n", "<leader>sh", function() MiniPick.builtin.help() end, { desc = "Mini Help" })
--
-- keymap.set("n", "<leader>sd", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Picker Diagnostics" })
-- keymap.set("n", "<leader>sk", function() MiniExtra.pickers.keymaps() end, { desc = 'Search keymaps' })
-- keymap.set("n", "<leader>sb", function() MiniPick.builtin.buffers() end, { desc = "Mini Buffer Picker" })
--
-- keymap.set('n', 'grr', function() MiniExtra.pickers.lsp({ scope = 'references' }) end, { desc = 'LSP references' })
-- keymap.set('n', 'grd', function() MiniExtra.pickers.lsp({ scope = 'definition' }) end, { desc = 'LSP definitions' })
--
-- LSP --
lsp.enable('ruff')
-- lsp.enable('ty')
lsp.enable('pyrefly')

-- Autocommands --

-- Plugins --
require('iron.core').setup {
    config = {
        repl_definition = {
            python = {
				command = { "ipython", "--no-autoindent" },
				format = require("iron.fts.common").bracketed_paste_python,
				block_dividers = { "# %%", "#%%" },
				env = {PYTHON_BASIC_REPL = "1"}
			},
        },
        repl_open_cmd = require('iron.view').split.rightbelow('35%'),
    },
    keymaps = {
        -- REPL management
        toggle_repl = '<leader>rr',
        restart_repl = '<leader>rR',
        interrupt = '<leader>ri',
        clear = '<leader>rc',
        exit = '<leader>rq',

        -- Code execution
        send_line = '<leader>rl',
        visual_send = '<leader>rs',
        send_motion = '<leader>rs',
        send_file = '<leader>rf',
        send_paragraph = '<leader>rp',
        send_until_cursor = '<leader>ru',
        send_code_block = '<leader>rb',
        send_code_block_and_move = '<leader>rn',

        -- Marking code
        mark_motion = '<leader>rm',
        mark_visual = '<leader>rm',
        send_mark = '<leader>re',
        remove_mark = '<leader>rd',

        cr = '<leader>r<CR>',
    },
	ignore_blank_lines = true
}

-- Window management
vim.keymap.set('n', '<leader>rw', '<cmd>IronFocus<CR>')
vim.keymap.set('n', '<leader>re', '<C-w>k', { desc = 'Return to editor' })
-- vim.keymap.set('n', '<leader>rh', '<cmd>IronHide<CR>')
vim.keymap.set('t', '<Esc><Esc>', [[<C-\><C-n>]], { silent = true, desc = 'Exit terminal mode' })

require('fzf-lua').setup(
	{
    actions = {
        files = {
			true,
            ['ctrl-s'] = require('fzf-lua.actions').file_vsplit,
        },
    },
}
)
require('todo-comments').setup { signs = true }

require("mini.ai").setup()

require("mini.surround").setup()

require("mini.pairs").setup()

require("mini.comment").setup()

require("mini.bracketed").setup()

require("mini.statusline").setup()

require('mini.tabline').setup()

option.pumheight = 6
require('mini.completion').setup()
-- require("mini.jump").setup()

require('mini.diff').setup()

local clue = require("mini.clue")

clue.setup({
    triggers = {
        -- Leader
        { mode = "n", keys = "<Leader>" },
        { mode = "x", keys = "<Leader>" },

        -- Built-in navigation families
        { mode = "n", keys = "g" },
        { mode = "x", keys = "g" },

        { mode = "n", keys = "[" },
        { mode = "n", keys = "]" },

        { mode = "n", keys = "z" },

        -- mini.surround
        { mode = "n", keys = "s" },
    },

    clues = {
        clue.gen_clues.builtin_completion(),
        clue.gen_clues.g(),
        clue.gen_clues.marks(),
        clue.gen_clues.registers(),
        clue.gen_clues.square_brackets(),
        clue.gen_clues.windows(),
        clue.gen_clues.z(),
    },

    window = {
        config = function()
            return {
                width = math.floor(vim.o.columns * 0.35),
                height = math.floor(vim.o.lines * 0.4),
            }
        end,
    },
})


--- Mini Icons ---
if vim.g.have_nerd_font then
	require('mini.icons').setup()
	MiniIcons.mock_nvim_web_devicons()
end


