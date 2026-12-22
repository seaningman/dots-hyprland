-- The wallpaper carousel fades itself
hl.layer_rule({ match = { namespace = "quickshell:wallpaperCarousel" }, no_anim = true})

-- Override the default no_blur rule only for Kitty.
local settings = io.open(HOME .. "/.config/illogical-impulse/config.json", "r")
if settings then
    local config = settings:read("*a")
    settings:close()
    if config:match('"kittyBlur"%s*:%s*true') then
        -- Hyprland shares the blur radius across all blurred surfaces.
        local size = tonumber(config:match('"kittyBlurSize"%s*:%s*(%d+)')) or 10
        hl.config({ decoration = { blur = { size = math.max(1, math.min(20, size)) } } })
        hl.window_rule({ match = { class = "^kitty$" }, no_blur = false })
    end
end
