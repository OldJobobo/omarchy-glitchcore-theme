-- Glitchcore — Cathode Charcoal / Coral Sync Pulse / Sharp Scanline Snap
-- Omarchy 4.5+ theme-level presentation only.
local activeBorderColor = {
  colors = {
    "rgb(A991FF)", "rgb(A991FF)", "rgb(C5B5FF)",
    "rgb(FF607E)", "rgb(FFFFFF)", "rgb(8DF3FA)",
    "rgb(45E0EE)", "rgb(45E0EE)",
  },
  angle = 28,
}
local inactiveBorderColor = "rgba(403057AA)"
local shadowColor = "rgba(090709CC)"
local shellSurfaces = "^(omarchy-bar|omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-network-qr|omarchy-network-speedtest|omarchy-disk-speedtest|omarchy-speed-test)$"

hl.config({
  general = {
    col = { active_border = activeBorderColor, inactive_border = inactiveBorderColor },
    border_size = 2,
    gaps_in = 8,
    gaps_out = 14,
  },
  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = "rgb(D4F350)",
      border_locked_inactive = inactiveBorderColor,
    },
  },
  decoration = {
    rounding = 2,
    rounding_power = 2,
    blur = {
      enabled = true,
      size = 7,
      passes = 2,
      noise = 0.028,
      contrast = 0.96,
      brightness = 0.84,
      vibrancy = 0.18,
      vibrancy_darkness = 0.70,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 22,
      render_power = 3,
    },
  },
})

hl.curve("glitchSnap", { type = "bezier", points = { { 0.12, 1.0 }, { 0.24, 1.0 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.2, bezier = "glitchSnap", style = "popin 88%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.2, bezier = "easeInOutCubic", style = "popin 95%" })
hl.animation({ leaf = "border", enabled = true, speed = 3.6, bezier = "glitchSnap" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.4, bezier = "glitchSnap", style = "slide" })

hl.layer_rule({
  name = "glitchcore-shell-blur",
  match = { namespace = shellSurfaces },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
