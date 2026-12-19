local is_tablet = vim.env.IS_TABLET == "true"
return {
	{
		"obsidian-nvim/obsidian.nvim",
		-- Ejecutar solo en mi vault
		-- ──────────────────────────────────────────────────────────────────────
		event = {
			"BufReadPre " .. vim.fn.resolve(vim.fn.expand(vim.env.RUTA_VAULT or "")) .. "/**.md",
			"BufNewFile " .. vim.fn.resolve(vim.fn.expand(vim.env.RUTA_VAULT or "")) .. "/**.md",
		},
		-- cond = function()
		-- 	local vault = vim.env.RUTA_VAULT
		-- 	if not vault or vault == "" then
		-- 		return false
		-- 	end
		-- 	-- Expandimos la ruta de manera segura
		-- 	local expanded_vault = vim.fn.expand(vault)
		-- 	local current_file = vim.api.nvim_buf_get_name(0)
		--
		-- 	-- Si el búfer no tiene nombre, devolvemos false para evitar errores
		-- 	if current_file == "" then
		-- 		return false
		-- 	end
		--
		-- 	return current_file:find(expanded_vault, 1, true) ~= nil
		-- end,
		-- ──────────────────────────────────────────────────────────────────────
		init = function()
			require("which-key").add({
				{ " o", group = "Obsidian", icon = "🪨" },
			})
		end,

		version = false, -- use latest release, remove to use latest commit
		lazy = true,
		-- ft = "markdown",
		---@module 'obsidian'
		---@type obsidian.config
		dependencies = {
			"nvim-lua/plenary.nvim",
			"saghen/blink.cmp",
			"nvim-telescope/telescope.nvim",
			"nvim-tree/nvim-web-devicons",
			"folke/snacks.nvim",
		},

		keys = {
			-- Normal
			{ " oN", "<cmd> Obsidian new_from_template<CR>", desc = "New template" },
			{ " oo", "<cmd> Obsidian open <CR>", desc = "Open App" },
			{ " op", "<cmd> Obsidian paste_img <CR>", desc = "Paste Img" },
			-- File

			{ " or", "<cmd> Obsidian rename <CR>", desc = "Renombrar Archivo" },
			{ " oi", "<cmd> Obsidian template<CR>", desc = "Inserta Template" },
			-- Obsidian properties
			-- List
			{ " ol", "<cmd> Obsidian toc <CR>", desc = "List - Header's" },
			-- :Obsidian links - get a picker list of all links in current note
			-- :Obsidian footnotes - get a select list of all footnotes in current note, with preview
			-- :Obsidian tags [TAG ...] - get a picker list of all occurrences of the given tags

			-- Jumper
			{ " oq", "<cmd> Obsidian quick_switch <CR>", desc = "Busqueda" },
			{ " ob", "<cmd> Obsidian backlinks<CR>", desc = "Backlinks/s" },
			{ " of", "<cmd> Obsidian follow_link<CR>", desc = "Seguir link" },
			-- Dailies
			{ " od", "<cmd> Obsidian today <CR>", desc = "file Today" },
			{ " oy", "<cmd> Obsidian yesterday <CR>", desc = "file Yesterday" },
			{ " ot", "<cmd> Obsidian tomorrow <CR>", desc = "file Tomorrow" },

			-- Visual
			{ " oE", "<cmd> Obsidian extract_note<cr>", mode = "x", desc = "Extraer + New" },
		},

		--          ╭─────────────────────────────────────────────────────────╮
		--          │                      Configuracion                      │
		--          ╰─────────────────────────────────────────────────────────╯
		opts = {
			legacy_commands = false, -- this will be removed in 4.0.0

			-- RUTAS
			-- ──────────────────────────────────────────────────────────────────────
			attachments = {
				img_folder = "attachments/",
			},
			workspaces = {
				{
					name = "__Zettelkasten",
					path = vim.env.RUTA_VAULT,
				},
				-- {
				-- 	name = "Termux-tablet",
				-- 	path = "~/TarjetaSD/__Zettelkasten",
				-- },
			},
			-- Directorio predeterminado para notas nuevas generales o rápidas
			note = {
				template = "Coornell-04",
			},

			notes_subdir = "+/",
			new_notes_location = "notes_subdir",
			-- picker = { name = "telescope.nvim" },
			daily_notes = {
				folder = "10. Dailies/",
				template = "Bullet-02",
			},

			templates = {
				default = "Basico",
				-- main
				folder = "Plantillas",
				-- config
				customizations = {
					-- tem.
					Medio = {
						notes_subdir = "00. Medios/",
					},
					-- tem.
					-- 	Basico = {
					-- 		notes_subdir = "+",
					-- 	},
				},
			},

			-- Entorno
			-- ──────────────────────────────────────────────────────────────────────
			picker = {
				name = "snacks.picker", -- use snacks picker
				-- name = "telescope.nvim", -- or telescope
				-- name = "fzf-lua",     -- or fzf-lua
				-- name = "mini.pick", -- or mini.pick
			},
			-- ========== Optimizaciones para Termux / vault grande ==========
			ui = {
				enable = not is_tablet, -- Desactiva iconos y resaltados visuales (recomendado)
			},

			footer = {
				enabled = not is_tablet, -- Evita jobs constantes de backlinks
			},

			search = {
				max_lines = is_tablet and 400 or 1000,
				-- max_lines = 400, -- Reduce carga al buscar (default 1000)
				-- sort_by = false, -- Descomenta si quieres aún más velocidad
			},

			cache = {
				enabled = true, -- Mejora el rendimiento de quick_switch y búsquedas
			},
		},

		-- Extendemos el comportamiento usando la función config
		config = function(_, opts)
			-- 1. Ejecuta el setup oficial pasando la tabla 'opts' definida arriba
			require("obsidian").setup(opts)

			-- 2. Inyecta el código o función de la discusión #489
			local obsidian = require("obsidian")
			local client = obsidian.get_client()

			-- Código extraído de la discusión (ejemplo de extensión del cliente local):
			-- client.mi_nueva_funcion = function(self) ... end
		end,
	},
}
