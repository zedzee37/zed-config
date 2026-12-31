return { 'nvim-telescope/telescope.nvim', tag = 'v0.2.0',
	dependencies = { 'nvim-lua/plenary.nvim' },
	config = function()
		local telescope = require("telescope")
		local builtin = require('telescope.builtin')
		local actions = require("telescope.actions")
		local utils = require("telescope.utils")

		telescope.setup({
			defaults = {
				mappings = {
					i = {
						["<C-Down>"] = actions.cycle_history_next,
						["<C-Up>"] = actions.cycle_history_prev,
					},
					n = {
						["<C-Down>"] = actions.cycle_history_next,
						["<C-Up>"] = actions.cycle_history_prev,
					},
				},
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case"
				}
			}
		})
		telescope.load_extension("fzf")

		vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
		vim.keymap.set('n', '<leader>gf', builtin.git_files, {})
		vim.keymap.set('n', '<leader>pg', builtin.live_grep)
		vim.keymap.set('n', '<leader>ff', function() builtin.find_files({ cwd = utils.buffer_dir() }) end, {})
		vim.keymap.set('n', '<leader>gg', builtin.grep_string)
		vim.keymap.set('n', '<leader>s', builtin.lsp_document_symbols, {})
		vim.keymap.set('n', '<leader>i', builtin.lsp_implementations, {})
		vim.keymap.set('n', '<leader>u', builtin.lsp_references, {})
		vim.keymap.set('n', '<leader>ts', ":Telescope tmux sessions<CR>", { desc = "[T]mux [S]essions" })
	end
}

