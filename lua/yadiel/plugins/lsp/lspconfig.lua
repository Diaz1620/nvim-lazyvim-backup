-- Keymaps
--
-- return {
--   {
--     "neovim/nvim-lspconfig",
--     dependencies = {
--       "williamboman/mason.nvim",
--       "williamboman/mason-lspconfig.nvim",
--       "hrsh7th/cmp-nvim-lsp",
--       "hrsh7th/cmp-buffer",
--       "hrsh7th/cmp-path",
--       "hrsh7th/cmp-cmdline",
--       "hrsh7th/nvim-cmp",
--       "L3MON4D3/LuaSnip",
--       "saadparwaiz1/cmp_luasnip",
--       "j-hui/fidget.nvim",
--     },
--
--     config = function()
--       -- local cmp = require('cmp')
--       local lspconfig = require("lspconfig")
--       local cmp_lsp = require("cmp_nvim_lsp")
--       local capabilities = vim.tbl_deep_extend(
--         "force",
--         {},
--         vim.lsp.protocol.make_client_capabilities(),
--         cmp_lsp.default_capabilities())
--
--       require("fidget").setup({})
--       require("mason").setup()
--       require("mason-lspconfig").setup({
--         ensure_installed = {
--           "lua_ls",
--           -- "rust_analyzer",
--           "ts_ls",
--           "emmet_ls",
--           "tailwindcss",
--           -- "prettierd",
--           -- "prettier",
--           "shopify_theme_ls",
--         },
--         handlers = {
--           function(server_name) -- default handler (optional)
--
--             require("lspconfig")[server_name].setup {
--               capabilities = capabilities,
--             }
--           end,
--
--           ['rust_analyzer'] = function() end,
--
--           ["lua_ls"] = function()
--             lspconfig.lua_ls.setup {
--               capabilities = capabilities,
--               settings = {
--                 Lua = {
--                   diagnostics = {
--                     globals = { "vim", "it", "describe", "before_each", "after_each" },
--                   }
--                 }
--               }
--             }
--           end,
--           ["emmet_ls"] = function()
--             lspconfig.emmet_ls.setup {
--               capabilities = capabilities,
--               filetypes = { 'html', 'typescriptreact', 'javascriptreact', 'css', 'sass', 'scss', 'liquid' },
--               init_options = {
--                 html = {
--                   options = {
--                     -- for possible options, see: https://github.com/emmetio/emmet/blob/master/src/config.ts#l79-l267
--                     ["bem.enabled"] = true,
--                   },
--                 },
--               },
--             }
--           end,
--           --[[ ["rust_analyzer"] = function()
--             lspconfig.emmet_ls.setup({
--               capabilities = capabilities,
--               filetypes = {"rust"},
--               root_dir = 
--             })
--           end, ]]
--         }
--       })
--
--
--       -- local cmp_select = { behavior = cmp.SelectBehavior.Select }
--       --
--       -- cmp.setup({
--       --   snippet = {
--       --     expand = function(args)
--       --       require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
--       --     end,
--       --   },
--       --   mapping = cmp.mapping.preset.insert({
--       --     ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
--       --     ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
--       --     ['<C-y>'] = cmp.mapping.confirm({ select = true }),
--       --     ["<C-Space>"] = cmp.mapping.complete(),
--       --   }),
--       --   sources = cmp.config.sources({
--       --     { name = 'nvim_lsp' },
--       --     { name = 'luasnip' }, -- For luasnip users.
--       --   }, {
--       --       { name = 'buffer' },
--       --     })
--       -- })
--
--       vim.diagnostic.config({
--         -- update_in_insert = true,
--         float = {
--           focusable = false,
--           style = "minimal",
--           border = "rounded",
--           source = "always",
--           header = "",
--           prefix = "",
--         },
--         virtual_text = false,
--       })
--
--       vim.api.nvim_create_autocmd('LspAttach', {
--         callback = function(args)
--           vim.keymap.set('n', '<leader>ra', vim.lsp.buf.rename, { buffer = args.buf })
--           vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, { buffer = args.buf })
--           -- vim.keymap.set('n', 'gr', vim.lsp.buf.references, { buffer = args.buf })
--           -- this is a key map to taggle virtual_text. Needs to read if it is currently true or false
--           -- vim.keymap.set('n', 'ltd', function ()
--           --
--           -- end, { buffer = args.buf })
--
--           -- prevent loading LSP for minified VBT files
--           local buf_info = vim.fn.getbufinfo(args.buf)
--           local buf_name = buf_info[1].name
--           local exclude_pattern = {
--             "assets/global.vbt.js",
--             "assets/global.vbt.css"
--           }
--           for _,name in ipairs(exclude_pattern) do
--             if string.match(buf_name, name) then
--               vim.cmd "LspStop"
--             end
--           end
--         end,
--       })
--     end
--   },
--
--   {
--     'dense-analysis/ale',
--     config = function()
--       -- Configuration goes here.
--       local g = vim.g
--
--       g.ale_ruby_rubocop_auto_correct_all = 1
--
--       g.ale_linters = {
--         ruby = {'rubocop', 'ruby'},
--         lua = {'lua_language_server'},
--         liquid = 'all'
--       }
--     end
--   }
-- }



return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/neodev.nvim", opts = {} },
	},
	config = function()
		-- import lspconfig plugin
		local lspconfig = require("lspconfig")

		-- import mason_lspconfig plugin
		local mason_lspconfig = require("mason-lspconfig")

		-- import cmp-nvim-lsp plugin
		local cmp_nvim_lsp = require("cmp_nvim_lsp")

		local keymap = vim.keymap -- for conciseness

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				-- Buffer local mappings.
				-- See `:help vim.lsp.*` for documentation on any of the below functions
				local opts = { buffer = ev.buf, silent = true }

				-- set keybinds
				opts.desc = "Show LSP references"
				keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

				opts.desc = "Go to declaration"
				keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

				opts.desc = "Show LSP definitions"
				keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

				opts.desc = "Show LSP implementations"
				keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

				opts.desc = "Show LSP type definitions"
				keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

				opts.desc = "See available code actions"
				keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

				opts.desc = "Smart rename"
				keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

				opts.desc = "Show buffer diagnostics"
				keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

				opts.desc = "Show line diagnostics"
				keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

				opts.desc = "Go to previous diagnostic"
				keymap.set("n", "[d", vim.diagnostic.goto_prev, opts) -- jump to previous diagnostic in buffer

				opts.desc = "Go to next diagnostic"
				keymap.set("n", "]d", vim.diagnostic.goto_next, opts) -- jump to next diagnostic in buffer

				opts.desc = "Show documentation for what is under cursor"
				keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

				opts.desc = "Restart LSP"
				keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary
			end,
		})

		-- used to enable autocompletion (assign to every lsp server config)
		local capabilities = cmp_nvim_lsp.default_capabilities()

		-- Change the Diagnostic symbols in the sign column (gutter)
		-- (not in youtube nvim video)
		local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
		for type, icon in pairs(signs) do
			local hl = "DiagnosticSign" .. type
			vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
		end

		mason_lspconfig.setup_handlers({
			-- default handler for installed servers
			function(server_name)
				lspconfig[server_name].setup({
					capabilities = capabilities,
				})
			end,
			["svelte"] = function()
				-- configure svelte server
				lspconfig["svelte"].setup({
					capabilities = capabilities,
					on_attach = function(client, bufnr)
						vim.api.nvim_create_autocmd("BufWritePost", {
							pattern = { "*.js", "*.ts" },
							callback = function(ctx)
								-- Here use ctx.match instead of ctx.file
								client.notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
							end,
						})
					end,
				})
			end,
			["graphql"] = function()
				-- configure graphql language server
				lspconfig["graphql"].setup({
					capabilities = capabilities,
					filetypes = { "graphql", "gql", "svelte", "typescriptreact", "javascriptreact" },
				})
			end,
			["emmet_ls"] = function()
				-- configure emmet language server
				lspconfig["emmet_ls"].setup({
					capabilities = capabilities,
					filetypes = {
						"html",
						"typescriptreact",
						"javascriptreact",
						"css",
						"sass",
						"scss",
						"less",
						"svelte",
						"liquid",
					},
					init_options = {
						html = {
							options = {
								-- for possible options, see: https://github.com/emmetio/emmet/blob/master/src/config.ts#l79-l267
								["bem.enabled"] = true,
							},
						},
					},
				})
			end,
			["lua_ls"] = function()
				-- configure lua server (with special settings)
				lspconfig["lua_ls"].setup({
					capabilities = capabilities,
					settings = {
						Lua = {
							-- make the language server recognize "vim" global
							diagnostics = {
								globals = { "vim" },
							},
							completion = {
								callSnippet = "Replace",
							},
						},
					},
				})
			end,
		})
	end,
}
