-- Palettes derived from Rex's built-in themes.
-- Source: /Applications/Rex.app/Contents/Resources/SuperUI_SuperDesignTokens.bundle/Contents/Resources/themes.json
local M = {}

M.static_noir = {
	ansi = {
		"#1a1a1a",
		"#ff4d42",
		"#9fd08a",
		"#e6c15c",
		"#7fb2e8",
		"#d093d0",
		"#74cfd1",
		"#c9c9c9",
		"#666666",
		"#ff6e64",
		"#b7e2a3",
		"#f2d47c",
		"#9dc7f2",
		"#e0aede",
		"#93e1e2",
		"#ffffff",
	},

	palette = {
		_nc = "#101010",
		base = "#0a0a0a",
		surface = "#0e0e0e",
		overlay = "#191919",
		muted = "#666666",
		subtle = "#818181",
		text = "#ededed",

		love = "#ff4d42",
		gold = "#e6c15c",
		pine = "#9fd08a",
		foam = "#74cfd1",
		iris = "#7fb2e8",
		rose = "#d093d0",
		leaf = "#a7d08d",

		highlight_low = "#141414",
		highlight_med = "#262626",
		highlight_high = "#333333",
		border = "#404040",

		-- Rex uses #ff3b30 here; white is intentionally higher-contrast.
		cursor = "#ffffff",
		cursor_text = "#0a0a0a",
		selection = "#333333",
		selection_text = "#ffffff",

		none = "NONE",
	},
}

return M
