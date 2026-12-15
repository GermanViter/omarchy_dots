-- Follows the active Omarchy theme without pulling in LazyVim.
--
-- Omarchy's theme/neovim.lua is written for LazyVim: it lists the colorscheme
-- plugin plus a { "LazyVim/LazyVim", opts = { colorscheme = ... } } entry.
-- Loading that file as-is installs LazyVim into this config, so keep the
-- colorscheme plugins, drop the LazyVim entry, and apply its colorscheme here.
--
-- Keep this a regular file: Omarchy's migrations only relink theme.lua when
-- it is a symlink, so a real file is left alone.
local omarchy_theme = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")

local fallback = {
	"rose-pine/neovim",
	name = "rose-pine",
	priority = 1000,
	config = function()
		require("rose-pine").setup({
			styles = { comments = { italic = false } },
		})
		vim.cmd.colorscheme("rose-pine")
	end,
}

local ok, spec = pcall(dofile, omarchy_theme)
if not ok or type(spec) ~= "table" then
	return fallback
end

local plugins, colorscheme = {}, nil
for _, plugin in ipairs(spec) do
	if type(plugin) == "table" and plugin[1] == "LazyVim/LazyVim" then
		colorscheme = plugin.opts and plugin.opts.colorscheme
	else
		table.insert(plugins, plugin)
	end
end

if not colorscheme or #plugins == 0 then
	return fallback
end

-- LazyDone fires once startup plugins are loaded, before the UI is drawn.
vim.api.nvim_create_autocmd("User", {
	pattern = "LazyDone",
	once = true,
	callback = function()
		local applied = pcall(function()
			if type(colorscheme) == "function" then
				colorscheme()
			else
				vim.cmd.colorscheme(colorscheme)
			end
		end)
		if not applied then
			vim.notify("Omarchy colorscheme failed to load: " .. tostring(colorscheme), vim.log.levels.WARN)
		end
	end,
})

return plugins
