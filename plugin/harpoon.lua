vim.pack.add({
	{ src = GH .. "nvim-lua/plenary.nvim" },
	{ src = GH .. "ThePrimeagen/harpoon", version = "harpoon2" },
})
local harpoon
local function hp()
	if not harpoon then
		harpoon = require("harpoon")
		harpoon:setup()
	end
	return harpoon
end

local maps = {
	{
		k = "<leader>a",
		d = "Harpoon add file",
		m = function()
			hp():list():add()
		end,
	},
	{
		k = "<C-e>",
		d = "Harpoon menu",
		m = function()
			hp().ui:toggle_quick_menu(harpoon:list())
		end,
	},
	{
		k = "<C-h>",
		d = "Harpoon file 1",
		m = function()
			hp():list():select(1)
		end,
	},
	{
		k = "<C-j>",
		d = "Harpoon file 2",
		m = function()
			hp():list():select(2)
		end,
	},
	{
		k = "<C-k>",
		d = "Harpoon file 3",
		m = function()
			hp():list():select(3)
		end,
	},
	{
		k = "<C-l>",
		d = "Harpoon file 4",
		m = function()
			hp():list():select(4)
		end,
	},
	{
		k = "<C-p>",
		d = "Harpoon previous",
		m = function()
			hp():list():prev()
		end,
	},
	{
		k = "<C-n>",
		d = "Harpoon next",
		m = function()
			hp():list():next()
		end,
	},
}

for _, map in ipairs(maps) do
	vim.keymap.set("n", map.k, map.m, { desc = map.d })
end
