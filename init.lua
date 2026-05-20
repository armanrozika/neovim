vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.mapleader = " "
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.linebreak = false
vim.opt.scrolloff = 10
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.wrap = false
vim.opt.linebreak = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.breakindent = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.hlsearch = false
vim.opt.showmode = false
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.signcolumn = "yes"
vim.opt.fileencoding = "utf-8"
vim.opt.clipboard = "unnamedplus"
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldtext = ""
vim.opt.foldlevel = 99
vim.opt.winborder = "rounded"
vim.opt.fillchars = { eob = "." }
vim.o.swapfile = false

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})
local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<Tab>", ":bnext<CR>")
vim.keymap.set("n", "<S-Tab>", ":bprevious<CR>")
-- disable the spacebar key's default behavior in normal and visual modes
vim.keymap.set({ "n", "v" }, "<space>", "<nop>", { silent = true })
vim.keymap.set("i", "jk", "<esc>")
vim.keymap.set("n", "<c-s>", "<cmd> w <cr>")
vim.keymap.set("n", "<c-q>", "<cmd> q <cr>")
vim.keymap.set("n", "<s-q>", "<cmd> q! <cr>")
vim.keymap.set("n", "<c-d>", "<c-d>zz")
vim.keymap.set("n", "<c-u>", "<c-u>zz")
vim.keymap.set("n", "x", '"_x')
vim.keymap.set("n", "<leader>lw", "<cmd>set wrap!<cr>")
--better undo behavior
vim.keymap.set("i", ",", ",<c-g>u")
vim.keymap.set("i", ".", ".<c-g>u")
vim.keymap.set("i", "(", "(<c-g>u")
vim.keymap.set("i", "[", "[<c-g>u")
vim.keymap.set("i", "=", "=<c-g>u")
vim.keymap.set("i", "<space>", "<space><c-g>u")
vim.keymap.set("i", "<cr>", "<cr><c-g>u")
-- mitigate minipairs and undo behavior
-- vim.keymap.set("i", "<CR>", function()
-- 	local line = vim.fn.getline(".")
-- 	local col = vim.fn.col(".") - 1
-- 	local next_char = string.sub(line, col + 1, col + 1)
-- 	if next_char == "}" or next_char == ")" or next_char == "]" or next_char == ">" then
-- 		return "<CR><ESC>O"
-- 	else
-- 		return "<CR><c-g>u"
-- 	end
-- end, { expr = true })
vim.keymap.set("n", "<leader>[", "<c-w>v")
-- navigate between splits
vim.keymap.set("n", "<c-k>", ":wincmd k<cr>")
vim.keymap.set("n", "<c-j>", ":wincmd j<cr>")
vim.keymap.set("n", "<c-h>", ":wincmd h<cr>")
vim.keymap.set("n", "<c-l>", ":wincmd l<cr>")
vim.keymap.set("n", "<leader>0", "<C-w>=")

--buffer
vim.keymap.set("n", "<leader>q", ":bd!<CR>", opts)

vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	-- { src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/windwp/nvim-ts-autotag" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/nvim-lua/plenary.nvim", branch = "master" },
	{ src = "https://github.com/muniftanjim/nui.nvim" },
	{
		src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
		version = vim.version.range("3"),
	},
	{
		src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
		build = "make",
		cond = function()
			return vim.fn.executable("make") == 1
		end,
	},
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/pmizio/typescript-tools.nvim" },
	{ src = "https://github.com/nvimtools/none-ls.nvim" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("*") },
	{ src = "https://github.com/akinsho/bufferline.nvim" },
	{ src = "https://github.com/linrongbin16/lsp-progress.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/windwp/nvim-autopairs" },
	{ src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
})

require("ibl").setup()
vim.keymap.set("n", "<leader>t", ":IBLToggle<CR>", { desc = "Toggle Indent Guides" })

require("bufferline").setup({
	options = {
		offsets = {
			{
				filetype = "neo-tree",
				text = "Explorer",
				text_align = "center",
				separator = false,
			},
		},
	},
})
require("nvim-autopairs").setup({
	event = "InsertEnter",
	config = true,
	opts = {},
})

require("lsp-progress").setup()
require("lualine").setup({
	event = { "VimEnter" },
	dependencies = {
		{
			"linrongbin16/lsp-progress.nvim",
			config = function()
				require("lsp-progress").setup()
			end,
		},
	},
	options = {
		theme = "auto",
		section_separators = "",
		disabled_filetypes = { "alpha", "neo-tree" },
	},
	sections = {
		lualine_c = {
			function()
				return require("lsp-progress").progress()
			end,
		},
		lualine_x = {},
		lualine_y = {},
		lualine_z = { "progress" },
	},
})
-- require("mini.pairs").setup()
-- require("mini.sessions").setup()
-- require("mini.statusline").setup()

require("nvim-treesitter").setup({
	ensure_installed = {
		"typescript",
		"tsx",
		"javascript",
		"html",
		"graphql",
	},
	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "tsx", "typescript", "typescriptreact", "graphql", "html" },
	callback = function(args)
		-- ensure html parser is loaded
		vim.treesitter.get_parser(args.buf, "html")
		vim.treesitter.get_parser(args.buf, "tsx")
		vim.treesitter.get_parser(args.buf, "graphql")

		-- restart treesitter so injections apply
		vim.treesitter.stop(args.buf)
		vim.treesitter.start(args.buf)
	end,
})

require("nvim-ts-autotag").setup()
vim.api.nvim_create_autocmd({ "FileType", "BufEnter" }, {
	pattern = "neo-tree",
	callback = function()
		-- Forces <Tab> to do absolutely nothing in this buffer
		vim.keymap.set("n", "<tab>", "<nop>", { buffer = true, remap = false, silent = true })
		vim.keymap.set("n", "<s-tab>", "<nop>", { buffer = true, remap = false, silent = true })
	end,
})
require("neo-tree").setup({
	enable_git_status = false,
	filesystem = {
		filtered_items = {
			hide_dotfiles = false,
			show_modified = false,
		},
	},
	window = {
		mapping_options = {
			noremap = true,
			nowait = true,
		},
		mappings = {
			["l"] = "open",
		},
	},
	popup_border_style = "rounded",
	default_component_configs = {
		indent = {
			indent_size = 2,
		},
		modified = {
			symbol = "●",
		},
	},
})

require("telescope").setup({
	defaults = {
		mappings = {
			n = {
				["d"] = require("telescope.actions").delete_buffer,
				["q"] = require("telescope.actions").close,
			},
		},
	},
	pickers = {
		find_files = {
			file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
			hidden = true,
			theme = "ivy",
		},
		buffers = {
			file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
			hidden = true,
			theme = "ivy",
		},

		live_grep = {
			file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
			additional_args = function(_)
				return { "--hidden" }
			end,
		},
	},
	extensions = {
		["ui-select"] = {
			require("telescope.themes").get_dropdown(),
		},
	},
})
require("mason").setup({
	config = true,
})
vim.lsp.config("*", {
	root_markers = { ".git", "package.json" }, -- Add or remove markers as needed
})

vim.keymap.set("n", "<leader>e", ":Neotree toggle position=left<CR>", { noremap = true, silent = true })
-- telescope keymaps
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "[ ] Find existing buffers" })

require("typescript-tools").setup({
	opts = {
		settings = {
			tsserver_plugins = {
				"gql.tada/ts-plugin",
			},
		},
	},
})

local null_ls = require("null-ls")
local formatting = null_ls.builtins.formatting
local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
null_ls.setup({
	sources = {
		formatting.prettierd,
		formatting.stylua,
	},
	on_attach = function(client, bufnr)
		if client:supports_method("textDocument/formatting") then
			vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = augroup,
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			})
		end
	end,
})

vim.lsp.enable({ "tailwindcss" })
-- vim.lsp.config("lua_ls", {
-- 	settings = {
-- 		Lua = {
-- 			completion = {
-- 				callSnippet = "Replace",
-- 			},
-- 			runtime = { version = "LuaJIT" },
-- 			workspace = {
-- 				checkThirdParty = false,
-- 				library = {
-- 					vim.env.VIMRUNTIME, -- The base directory (fast)
-- 					vim.fn.stdpath("config"), -- Your config dir (fast)
-- 				},
-- 			},
-- 			diagnostics = {
-- 				globals = { "vim" },
-- 				disable = { "missing-fields" },
-- 			},
-- 			format = {
-- 				enable = false,
-- 			},
-- 		},
-- 	},
-- })
vim.lsp.document_color.enable(false)
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- Lazy load on first insert mode entry (may not necessary)
local group = vim.api.nvim_create_augroup("BlinkCmpLazyLoad", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
	pattern = "*",
	group = group,
	once = true,
	callback = function()
		require("blink.cmp").setup({
			keymap = {
				preset = "none",
				["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
				["<S-Tab>"] = { "select_prev", "fallback" },
				["<Tab>"] = { "select_next", "fallback" },
				["<CR>"] = { "select_and_accept", "fallback" },
			},
			appearance = {
				nerd_font_variant = "mono",
				use_nvim_cmp_as_default = true,
			},
			completion = {
				documentation = { auto_show = false },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		})
	end,
})
require("catppuccin").setup({
	name = "catppuccin",
	auto_integrations = true,
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "macchiato",
		})
	end,
})
vim.cmd.colorscheme("catppuccin")
