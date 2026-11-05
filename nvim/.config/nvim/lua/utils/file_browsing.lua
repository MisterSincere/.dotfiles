-- utils/project_view.lua

local M = {}

local telescope_builtin = require("telescope.builtin")
local pane = require("utils.pane_helpers")

function M.project_view()
    local opts = {
	prompt_title = vim.fn.expand("%:t:r"),
	no_ignore = true,
	-- fd --type f --strip-cwd-prefix -I -e .h -e .cpp -e .cu -e .txt -e .cmake -e .comp -e .glsl -e .vert -e .frag -e .geom -e .prj -e .rg --exclude lib --exclude build
	find_command = {
	    'fd',
	    '--type', 'f',
	    '--strip-cwd-prefix',
	    '-e', '.h',
	    '-e', '.S',
	    '-e', '.isa',
	    '-e', '.hh',
	    '-e', '.cpp',
	    '-e', '.inl',
	    '-e', '.ron',
	    '-e', '.c',
	    '-e', '.cc',
	    '-e', '.sh',
	    '-e', '.lua',
	    '-e', '.vim',
	    '-e', '.qml',
	    '-e', '.desktop',
	    '-e', '.cu',
	    '-e', '.txt',
	    '-e', '.php',
	    '-e', '.twig',
	    '-e', '.cmake',
	    '-e', '.py',
	    '-e', '.comp',
	    '-e', '.conf',
	    '-e', '.typ',
	    '-e', '.yaml',
	    '-e', '.bib',
	    '-e', '.yml',
	    '-e', '.glsl',
	    '-e', '.vert',
	    '-e', '.frag',
	    '-e', '.geom',
	    '-e', '.prj',
	    '-e', '.prjinc',
	    '-e', '.rg',
	    '-e', '.json',
	    '-e', '.js',
	    '-e', '.ts',
	    '-e', '.css',
	    '-e', '.scss',
	    '-e', '.yaml',
	    '-e', '.gitignore',
	    '-e', '.rs',
	    '-e', '.toml',
	    '-e', '.vue',
	    '-e', '.html',
	    '-e', '.twig',
	    '-e', '.yml',
	    '-e', 'lib/vkrenderer',
	    '--exclude', 'var',
	    '--exclude', 'vendor',
	    '--exclude', 'bin',
	    '--exclude', 'lib',
	    '--exclude', 'lib/vkrenderer/libs',
	    '--exclude', 'build-debug',
	    '--exclude', 'build-release',
	    '--exclude', 'target',
	    '--exclude', 'vendor',
	    '--exclude', 'node_modules',
	    '--exclude', 'cmake-build-debug',
	    '--exclude', 'cmake-build-release',
	    '--exclude', 'build',
	},

	attach_mappings = function(_, map)
	    map("i", "<C-h>", function(_)
		local entry = require("telescope.actions.state").get_selected_entry()
		pane.ensure_left_split()
		vim.cmd(":e " .. entry.value)
	    end)
	    map("i", "<C-l>", function(_)
		local entry = require("telescope.actions.state").get_selected_entry()
		pane.ensure_right_split()
		vim.cmd(":e " .. entry.value)
	    end)
	    map("i", "<C-t>", function(_)
		local entry = require("telescope.actions.state").get_selected_entry()
		vim.cmd(":tabnew")
		vim.cmd(":e " .. entry.value)
		vim.cmd("stopinsert")
	    end)
	    return true
	end
    }

    telescope_builtin.find_files(opts)
end

return M
