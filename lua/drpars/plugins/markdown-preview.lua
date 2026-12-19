local windows = vim.fn.has("win32") == 1

-- Eklentinin install.cmd'si kullanılmıyor: Windows PowerShell 5.1 ile koşuyor,
-- nvim pwsh 7'den açılınca onun PSModulePath'ini devralıp Expand-Archive'da
-- düşüyor ve yine de 0 ile çıkıyor. curl ve tar Windows'la birlikte geliyor.
local function windows_kur(plugin)
	local bin = plugin.dir .. "/app/bin"
	local sys = vim.env.SystemRoot .. "/System32/"
	local zip = vim.fn.tempname() .. ".zip"
	local paket = vim.json.decode(table.concat(vim.fn.readfile(plugin.dir .. "/package.json"), "\n"))
	local url = "https://github.com/iamcco/markdown-preview.nvim/releases/download/v"
		.. paket.version
		.. "/markdown-preview-win.zip"
	vim.fn.mkdir(bin, "p")
	for _, cmd in ipairs({
		{ sys .. "curl.exe", "-fsSL", "-o", zip, url },
		{ sys .. "tar.exe", "-xf", zip, "-C", bin },
	}) do
		local r = vim.system(cmd, { text = true }):wait()
		if r.code ~= 0 then
			error("markdown-preview kurulamadı: " .. r.stderr)
		end
	end
	vim.fn.delete(zip)
end

return {
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = windows and windows_kur
			or "$HOME/.local/share/nvim/lazy/markdown-preview.nvim/app/install.sh",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }

			-- Windows'ta varsayılan tarayıcı yeterli; aşağıdaki gerekçe Hyprland'e özgü.
			if windows then
				return
			end

			-- Çalışılan workspace'te açılsın diye yeni pencere isteniyor; gerekçe
			-- live-preview.lua'da. Buradaki kaldıraç `mkdp_browser` DEĞİL: o yalnız
			-- çalıştırılabilirin adını alıyor, argüman alamıyor (app/lib/util/opener.js
			-- → spawn(command, [url], { shell: false })), "firefox --new-window"
			-- yazılırsa ENOENT olur. `mkdp_browserfunc` url ile çağrılan bir vim
			-- fonksiyonudur (app/server.js → plugin.nvim.call(browserfunc, [url])).
			vim.cmd([[
				function! MkdpOpenInNewWindow(url) abort
					call jobstart(['firefox', '--new-window', a:url], { 'detach': v:true })
				endfunction
			]])
			vim.g.mkdp_browserfunc = "MkdpOpenInNewWindow"
		end,
		ft = { "markdown" },
	},
}
