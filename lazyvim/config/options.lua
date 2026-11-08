-- Disable Trouble's current document-symbol breadcrumb in Lualine.
vim.g.trouble_lualine = false

local live_server_job
local live_server_root
local live_server_port = 5500

vim.api.nvim_create_user_command("LiveServerStart", function()
	if live_server_job and vim.fn.jobwait({ live_server_job }, 0)[1] == -1 then
		vim.notify("Live Server is already running at http://127.0.0.1:" .. live_server_port, vim.log.levels.INFO)
		return
	end

	live_server_root = vim.fn.getcwd()
	local job_id
	job_id = vim.fn.jobstart({
		"live-server",
		"--host",
		"127.0.0.1",
		"--port",
		tostring(live_server_port),
	}, {
		cwd = live_server_root,
		on_exit = function(_, code)
			vim.schedule(function()
				if live_server_job == job_id then
					live_server_job = nil
				end
				if code ~= 0 then
					vim.notify("Live Server exited with status " .. code, vim.log.levels.ERROR)
				end
			end)
		end,
	})

	if job_id <= 0 then
		vim.notify("Could not start Live Server", vim.log.levels.ERROR)
		return
	end
	live_server_job = job_id
	vim.notify("Live Server started at http://127.0.0.1:" .. live_server_port, vim.log.levels.INFO)
end, { desc = "Start Live Server in the current directory" })

vim.api.nvim_create_user_command("LiveServerStop", function()
	if not live_server_job then
		vim.notify("Live Server is not running", vim.log.levels.WARN)
		return
	end

	vim.fn.jobstop(live_server_job)
	live_server_job = nil
	vim.notify("Live Server stopped", vim.log.levels.INFO)
end, { desc = "Stop Live Server" })

vim.api.nvim_create_user_command("LiveServerOpen", function()
	if not live_server_job then
		vim.notify("Start Live Server first with :LiveServerStart", vim.log.levels.WARN)
		return
	end

	local url = "http://127.0.0.1:" .. live_server_port .. "/"
	vim.fn.jobstart({ "zen", url }, { detach = true })
end, { desc = "Open the project index in Zen Browser" })

vim.opt.cursorline = true
vim.opt.relativenumber = false
vim.opt.signcolumn = "no"
vim.opt.statuscolumn = "%=%2l "

vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
	callback = function(event)
		local buftype = vim.bo[event.buf].buftype
		local filetype = vim.bo[event.buf].filetype
		vim.opt_local.cursorline = buftype ~= "" or filetype == "snacks_picker_list"
	end,
})

vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", { link = "Visual" })

local function set_picker_transparency()
	for _, group in ipairs({
		"SnacksPicker",
		"SnacksPickerInput",
		"SnacksPickerList",
		"SnacksPickerPreview",
		"SnacksPickerBorder",
		"SnacksPickerBox",
		"SnacksPickerTitle",
		"SnacksPickerFooter",
	}) do
		vim.api.nvim_set_hl(0, group, { bg = "NONE", nocombine = true })
	end
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_picker_transparency })
vim.api.nvim_create_autocmd("User", {
	pattern = "VeryLazy",
	callback = set_picker_transparency,
})
set_picker_transparency()

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })
	end,
})
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })

local dashboard_laststatus
local function hide_dashboard_statusline()
	if vim.bo.filetype ~= "snacks_dashboard" then
		return
	end
	if dashboard_laststatus == nil then
		dashboard_laststatus = vim.g.lualine_laststatus or vim.o.laststatus
	end
	vim.opt.laststatus = 0
	vim.opt_local.statusline = ""
end

vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "WinEnter" }, {
	callback = hide_dashboard_statusline,
})
vim.api.nvim_create_autocmd("User", {
	pattern = "VeryLazy",
	callback = function()
		vim.schedule(hide_dashboard_statusline)
	end,
})

vim.api.nvim_create_autocmd("BufLeave", {
	callback = function(event)
		if vim.bo[event.buf].filetype == "snacks_dashboard" and dashboard_laststatus ~= nil then
			vim.opt.laststatus = dashboard_laststatus
			dashboard_laststatus = nil
		end
	end,
})
