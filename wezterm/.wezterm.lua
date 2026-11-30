-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.
local function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return "Catppuccin Mocha"
	else
		return "Catppuccin Latte"
	end
end

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.window_close_confirmation = "NeverPrompt"

-- or, changing the font size and color scheme.
config.font_size = 17
-- config.color_scheme = "Gruvbox Dark (Gogh)"
--config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())
--config.color_scheme = "Lunaria Light (Gogh)"
--config.color_scheme = "GruvboxLight"
--config.color_scheme = "Dracula (Official)"
config.color_scheme = "Solarized Light (Gogh)"

config.default_cursor_style = "SteadyBar"
config.cursor_blink_rate = 0
config.line_height = 1.15
config.freetype_load_target = "Light"
config.freetype_render_target = "HorizontalLcd"

config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = false

config.window_background_image_hsb = {
	saturation = 0.9,
	brightness = 0.95,
}

-- config.font = wezterm.font("JetBrains Mono", { weight = "Bold" })
config.font = wezterm.font("FiraCode Nerd Font", { weight = "Medium", stretch = "Normal", italic = false })

-- Finally, return the configuration to wezterm:
return config
