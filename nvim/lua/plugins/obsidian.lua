local workspaces = {}

local function add_workspace(name, env_var)
	local path = vim.loop.os_getenv(env_var)
	if path and path ~= "" and vim.fn.isdirectory(vim.fn.expand(path)) == 1 then
		table.insert(workspaces, { name = name, path = path })
	end
end

add_workspace("main", "OBSIDIAN_DIR")
add_workspace("personal", "OBSIDIAN_PERSONAL_DIR")

return {
	"epwalsh/obsidian.nvim",
	cond = #workspaces > 0,
	version = "*", -- recommended, use latest release instead of latest commit
	event = { "BufReadPre *.md", "BufNewFile *.md" },
	dependencies = {
		-- Required.
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",

		-- see below for full list of optional dependencies 👇
	},
	opts = {
		ui = {
			enable = true,
			checkboxes = {
				[" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
				["x"] = { char = "", hl_group = "ObsidianDone" },
				[">"] = { char = "", hl_group = "ObsidianRightArrow" },
				["~"] = { char = "󰰱", hl_group = "ObsidianTilde" },
				["!"] = { char = "", hl_group = "ObsidianImportant" },
				["-"] = { char = "", hl_group = "ObsidianImportant" },
			},
		},
		workspaces = workspaces,
		daily_notes = {
			folder = "Weekly",
			date_format = "%G/W%V",
			template = "template_weekly.md",
		},
		attachments = {
			img_folder = "Images",
		},
		mappings = {},
		templates = {
			folder = "Templates",
			substitutions = {
				last_week_link = function()
					return os.date("%G-W%V", os.time() + 32400 - 604800)
				end,
				next_week_link = function()
					return os.date("%G-W%V", os.time() + 32400 + 604800)
				end,
			},
		},
	},
}
