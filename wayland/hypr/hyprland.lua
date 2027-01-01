
-- start hyprland with start-hyprland

-- https://wiki.hypr.land/Configuring/Start/

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

-- log {{{1

---- log in /run/user/1001/hypr/$HYPRLAND_INSTANCE_SIGNATURE/hyprland.log

---- crash :
---- cat $XDG_RUNTIME_DIR/hypr/$(ls -t $XDG_RUNTIME_DIR/hypr/ | head -n 1)/hyprland.log
---- log :
---- cat $XDG_RUNTIME_DIR/hypr/$(ls -t $XDG_RUNTIME_DIR/hypr/ | head -n 2 | tail -n 1)/hyprland.log

-- invalid
--hl.set_config_value("debug:disable_logs", false)

-- helpers {{{1

---- calls like :
---- hl.bind('S', reset_and_exec('screenshot.sh &> ~/log/screenshot.log'))
---- does not work : hl.bind: must be dispatcher or lua funcion
---- ?????

-- local function reset_and_exec(runme)
-- 	hl.dispatch(hl.dsp.submap("reset"))
-- 	hl.dispatch(hl.dsp.exec_cmd(runme))
-- end

-- local function exec_and_reset(runme)
-- 	hl.dispatch(hl.dsp.exec_cmd(runme))
-- 	hl.dispatch(hl.dsp.submap("reset"))
-- end

-- local function exec_and_reset(runme)
-- 	local dispatch = 'hl.dispatch(' .. runme .. ')'
-- 	assert(load(dispatch))()
-- 	hl.dispatch(hl.dsp.submap("reset"))
-- end

local function notify(text)
    hl.notification.create({
        text = text,
        timeout = 30000,
        icon = "info",
        color = "rgba(5b3c11ff)",
    })
end

-- environment variables {{{1

--local hostname = os.getenv("HOSTNAME")
local hostname = io.popen("hostname"):read("*l")

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- permissions {{{1

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-- monitors, screens {{{1

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
	output   = "",
	mode     = "preferred",
	position = "auto",
	scale    = "auto",
})

-- input : keyboard, mouse, touchpad {{{1

hl.config({
	input = {
		--kb_layout  = "be",
		kb_layout  = "belge-meta-super-hyper,be,us",
		kb_variant = "",
		kb_model   = "",
		kb_options = "",
		kb_rules   = "",
		repeat_rate = 25,
		repeat_delay = 600,
		numlock_by_default = true,
		follow_mouse = 0,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
		touchpad = {
			tap_to_click = true,
			tap_button_map = "lrm",
			tap_and_drag = true,
			natural_scroll = false,
			scroll_factor = 1,
			disable_while_typing = true,
		},
	},
	cursor = {
		hide_on_key_press = true,
		inactive_timeout = 5,
		no_warps = true,
		--warp_on_monitor_change = 2,
		warp_on_change_workspace = 2,
		warp_on_toggle_special = 2,
	},
	misc = {
		mouse_move_enables_dpms = true,
		mouse_move_focuses_monitor = true,
	},
})

-- separate layouts for each keyboard {{{2

-- hl.device({
-- 	name = "logitech-usb-keyboard",
-- 	kb_layout  = "belge-meta-super-hyper,be,us",
-- 	kb_variant = "",
-- 	kb_model   = "",
-- 	kb_options = "",
-- 	kb_rules   = "",
-- })

-- hl.device({
-- 	name = "at-translated-set-2-keyboard",
-- 	kb_layout  = "belge-meta-super-hyper,be,us",
-- 	kb_variant = "",
-- 	kb_model   = "",
-- 	kb_options = "",
-- 	kb_rules   = "",
-- })

-- miscellaneous {{{2

-- hl.gesture({
-- 	fingers = 3,
-- 	direction = "horizontal",
-- 	action = "workspace"
-- })

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more

-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })

-- autostart {{{1

-- opening {{{2

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function ()

-- bars {{{2

	--hl.exec_cmd("waybar & ")

-- autostart script {{{2

-- neede in one exec because executed asynchronously

hl.exec_cmd([[
hypr-autostop.zsh >> ~/log/hypr-autostop.log 2>&1 ;
hypr-autostart.zsh >> ~/log/hypr-autostart.log 2>&1
]])

-- closing {{{2

end)

-- look and feel {{{1

-- generic {{{2

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/

hl.config({
	general = {
		gaps_in  = 5,
		gaps_out = 20,
		border_size = 2,
		col = {
			active_border   = { colors = {"rgba(6b3c11ee)", "rgba(5b3c11ee)"}, angle = 45 },
			inactive_border = "rgba(000000aa)",
		},
		resize_on_border = false,
		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,
		layout = "master",
	},
	decoration = {
		rounding       = 10,
		rounding_power = 2,
		active_opacity   = 1.0,
		inactive_opacity = 0.7,
		shadow = {
			enabled      = true,
			range        = 4,
			render_power = 3,
			color        = 0xee1a1a1a,
		},
		blur = {
			enabled   = false,
			size      = 3,
			passes    = 1,
			vibrancy  = 0.1696,
		},
	},
	animations = {
		enabled = false,
	},
})

-- https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
-- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- https://wiki.hypr.land/Configuring/Layouts/Monocle-Layout/

-- layouts {{{2

hl.config({
	master = {
		new_status = "master",
		orientation = "top",
		mfact = 0.618,
	},
	dwindle = {
		preserve_split = true,
		force_split = 2,
		default_split_ratio = 1.2,
	},
	scrolling = {
		direction = "left",
		-- 1 - golden_ratio^3
		--column_width = 0.764,
		column_width = 0.95,
		--explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
		fullscreen_on_one_column = true,
		follow_focus = true,
		wrap_focus = true,
		wrap_swapcol = true,
	},
})

-- animations {{{2

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
-- hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
-- hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
-- hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
-- hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs

-- hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

-- hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
-- hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
-- hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
-- hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
-- hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
-- hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
-- hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
-- hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
-- hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
-- hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
-- hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
-- hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
-- hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
-- hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
-- hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.

-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- rules {{{1

-- workspaces names {{{2

hl.workspace_rule({ workspace = "1", persistent = true, default_name = "term"})
hl.workspace_rule({ workspace = "2", persistent = true, default_name = "view"})
hl.workspace_rule({ workspace = "3", persistent = true, default_name = "edit"})
hl.workspace_rule({ workspace = "4", persistent = true, default_name = "system"})
hl.workspace_rule({ workspace = "5", persistent = true, default_name = "browser"})
hl.workspace_rule({ workspace = "6", persistent = true, default_name = "office"})
hl.workspace_rule({ workspace = "7", persistent = true, default_name = "artisan"})
hl.workspace_rule({ workspace = "8", persistent = true, default_name = "video"})
hl.workspace_rule({ workspace = "9", persistent = true, default_name = "game"})

-- workspaces monitors {{{2

-- hl.workspace_rule({
--     workspace = "1",
--     monitor = "eDP-1",
--     default = true,
-- })

-- hl.workspace_rule({
--     workspace = "2",
--     monitor = "DP-1",
--     default = true,
-- })

---- persistent

-- hl.workspace_rule({
--     workspace = "1",
--     monitor = "eDP-1",
--     default = true,
--     persistent = true,
-- })

-- hl.workspace_rule({
--     workspace = "2",
--     monitor = "DP-1",
--     default = true,
--     persistent = true,
-- })

-- workspaces layouts {{{2

hl.workspace_rule({
	--workspace = "name:view",
	workspace = 2,
	layout = "scrolling",
})

-- hl.workspace_rule({
--     workspace = "name:system",
--     layout = "dwindle",
-- })

hl.workspace_rule({
	workspace = 5,
	layout = "scrolling",
})

hl.workspace_rule({
	workspace = 8,
	layout = "scrolling",
})

hl.workspace_rule({
	workspace = "special:shell",
	layout = "monocle",
})

hl.workspace_rule({
	workspace = "special:calc",
	layout = "monocle",
})

-- windows {{{2

-- class {{{3

hl.window_rule({
	match = {
		class = "URxvt",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
	opacity = 0.95,
})

hl.window_rule({
	match = {
		class = "yad",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "org.pulseaudio.pavucontrol",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "pavucontrol-qt",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "hyprpwcenter",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "org.pipewire.Helvum",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "com.github.hluk.copyq",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		class = "blueman-manager",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

-- title {{{3

hl.window_rule({
	match = {
		title = "floating-term",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "kitty-dropdown",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "calc",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
    match = {
        title = "zshrun",
    },
    float = true,
	size = "700 120",
	move = "500 300",
})

hl.window_rule({
    match = {
        title = "zshrunterm",
    },
    float = true,
	size = "700 120",
	move = "500 300",
})

hl.window_rule({
    match = {
        title = "journal",
    },
    float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "wiremix",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "pulsemixer",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "ncmpcpp",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

hl.window_rule({
	match = {
		title = "rmpc",
	},
	float = true,
	size = "1200 600",
	move = "300 70",
})

-- windows and workspaces {{{3

-- term {{{4

-- view {{{4

hl.window_rule({
    match = {
        class = "org.kde.okular",
    },
    --workspace = "name:view",
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "org.gnome.Evince",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "npdf",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "sioyek",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "org.pwmt.zathura",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "Sxiv",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "Nsxiv",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "imv",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "vimiv",
    },
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "org.kde.gwenview",
    },
    workspace = "2",
})

-- edit {{{4

hl.window_rule({
    match = {
        class = "nvim-qt",
    },
    workspace = "3",
})

hl.window_rule({
    match = {
        class = "neovide",
    },
    workspace = "3",
})

-- system {{{4

-- browser {{{4

hl.window_rule({
    match = {
        class = "org.qutebrowser.qutebrowser",
    },
    workspace = "5",
})

hl.window_rule({
    match = {
		class = "firefox",
    },
    workspace = "5",
})

-- office {{{4

hl.window_rule({
    match = {
        class = "libreoffice-startcenter",
    },
    workspace = "6",
})

hl.window_rule({
    match = {
        class = "tradingview",
    },
    workspace = "6",
	opacity = 1.0,
})

-- artisan {{{4

hl.window_rule({
    match = {
        class = "org.frescobaldi.Frescobaldi",
    },
    workspace = "7",
})

hl.window_rule({
    match = {
        class = "MuseScore4",
    },
    workspace = "7",
})

-- video {{{4

hl.window_rule({
    match = {
        class = "vlc",
    },
    workspace = "8",
})

hl.window_rule({
    match = {
        class = "freetube",
    },
    workspace = "8",
})

-- game {{{4

hl.window_rule({
    match = {
        class = "wesnoth",
    },
    workspace = "9",
})

hl.window_rule({
    match = {
        class = "freeciv-gtk3.22",
    },
    workspace = "9",
})

-- miscellaneous {{{3

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name  = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name  = "fix-xwayland-drags",
	match = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},
	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name  = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move  = "20 monitor_h-120",
	float = true,
})

-- keybindings {{{1

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- modifiers {{{2

--local super = "SUPER"

local meta = "MOD1"
local super = "MOD4"
local hyper = "MOD3"

-- help {{{2

-- hl.bind(hyper .. " + F1", hl.dsp.exec_cmd(""))
-- hl.bind(hyper .. " + H", hl.dsp.exec_cmd(""))

-- hyprland {{{2

-- self {{{3

hl.bind(hyper .. " + R", hl.dsp.exec_cmd("hyprctl reload"))

hl.bind(hyper .. "+ Y", hl.dsp.submap("hyperland"))

hl.define_submap("hyperland", function()
	hl.bind("R", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl reload"))
	end)
	hl.bind("S", hl.dsp.exec_cmd([[
	hypr-autostop.zsh >> ~/log/hypr-autostop.log 2>&1
	uwsm stop
	]]))
	hl.bind("Q", hl.dsp.exec_cmd([[
	hypr-autostop.zsh >> ~/log/hypr-autostop.log 2>&1
	hyprshutdown
	]]))
	hl.bind("L", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd([[
		less-log.sh /run/user/$UID/hypr/$HYPRLAND_INSTANCE_SIGNATURE/hyprland.log
		]]))
	end)
	hl.bind("P", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd([[
		rm -f ~/log/hyprland-processes.log
		pstree -ap "$(pgrep -xo Hyprland)" > ~/log/hyprland-processes.log
		less-log.sh ~/log/hyprland-processes.log
		]]))
	end)
	hl.bind("E", function()
		hl.dispatch(hl.dsp.submap("reset"))
		--hl.dispatch(hl.dsp.exec_cmd( "rm /tmp/hypr-env.txt ; /usr/bin/env > /tmp/hypr-env.txt 2>&1"))
		hl.dispatch(hl.dsp.exec_cmd([[
		rm -f ~/log/hyprland-env.log
		tr '\0' '\n' < /proc/"$(pgrep -xo Hyprland)"/environ > ~/log/hyprland-env.log
		less-log.sh ~/log/hyprland-env.log
		]]))
	end)
	hl.bind("Z", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.dpms({action = "toggle"}))
	end)
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

-- keyboards {{{3

-- to switch keyboard layout
--
-- hyprctl switchxkblayout all next
-- hyprctl switchxkblayout all 0
-- hyprctl switchxkblayout all 1

hl.bind(super .. " + F10", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- monitors {{{3

hl.bind(super .. " + Home", hl.dsp.focus({monitor = "+1"}))

hl.bind(super .. " + End",
    hl.dsp.workspace.swap_monitors({
        monitor1 = 0,
        monitor2 = 1,
    })
)

-- hl.dsp.workspace.move({
--     workspace = 1,
--     monitor = "DP-1",
-- })

-- windows {{{3

hl.bind(super .. " + mu", hl.dsp.exec_cmd("rofi-windows.zsh"))

-- Move focus with mainMod + arrow keys

hl.bind(super .. " + end",  function ()
	local ws = hl.get_active_workspace()
	if not ws then return end
	if ws.tiled_layout == "master" then
		hl.dispatch(hl.dsp.layout("cycleprev"))
		hl.dispatch(hl.dsp.window.move({ direction = "up"}))
	elseif ws.tiled_layout == "scrolling" then
		hl.dispatch(hl.dsp.focus({ direction = "right" }))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
	elseif ws.tiled_layout == "monocle" then
		hl.dispatch(hl.dsp.layout("cyclenext"))
	end
end)

hl.bind(super .. " + home",  function ()
	local ws = hl.get_active_workspace()
	if not ws then return end
	if ws.tiled_layout == "master" then
		hl.dispatch(hl.dsp.window.move({ direction = "up"}))
	elseif ws.tiled_layout == "scrolling" then
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
	elseif ws.tiled_layout == "monocle" then
		hl.dispatch(hl.dsp.layout("cycleprev"))
	end
end)

hl.bind(super .. " + j",  function ()
	local ws = hl.get_active_workspace()
	if not ws then return end
	if ws.tiled_layout == "master" then
		hl.dispatch(hl.dsp.layout("cycleprev"))
		hl.dispatch(hl.dsp.window.move({ direction = "up"}))
	elseif ws.tiled_layout == "scrolling" then
		hl.dispatch(hl.dsp.focus({ direction = "right" }))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
	elseif ws.tiled_layout == "monocle" then
		hl.dispatch(hl.dsp.layout("cyclenext"))
	end
end)

hl.bind(super .. " + k",  function ()
	local ws = hl.get_active_workspace()
	if not ws then return end
	if ws.tiled_layout == "master" then
		hl.dispatch(hl.dsp.window.move({ direction = "up"}))
	elseif ws.tiled_layout == "scrolling" then
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
		hl.dispatch(hl.dsp.window.move({ direction = "left"}))
	elseif ws.tiled_layout == "monocle" then
		hl.dispatch(hl.dsp.layout("cycleprev"))
	end
end)

hl.bind(super .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(super .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(super .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(super .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(super .. "+ SHIFT + left", hl.dsp.window.move({ direction = "left"}))
hl.bind(super .. "+ SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(super .. "+ SHIFT + up", hl.dsp.window.move({ direction = "up"}))
hl.bind(super .. "+ SHIFT + down", hl.dsp.window.move({ direction = "down"}))

hl.bind(super .. "+ CONTROL + right", hl.dsp.window.resize({ x = 10, y = 0, relative = true}), { repeating = true })
hl.bind(super .. "+ CONTROL + left", hl.dsp.window.resize({ x = -10, y = 0, relative = true}), { repeating = true })
hl.bind(super .. "+ CONTROL + up", hl.dsp.window.resize({ x = 0, y = -10, relative = true}), { repeating = true })
hl.bind(super .. "+ CONTROL + down", hl.dsp.window.resize({ x = 0, y = 10, relative = true}), { repeating = true })

local closeWindowBind = hl.bind(hyper .. " + SHIFT + X", hl.dsp.window.close())
local closeWindowBind = hl.bind(hyper .. " + Delete", hl.dsp.window.close())

hl.bind(super .. "+ CONTROL + r", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
	-- arrows
	hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true}), { repeating = true })
	hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true}), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -10, relative = true}), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 10, relative = true}), { repeating = true })
	-- vim keys
	hl.bind("l", hl.dsp.window.resize({ x = 10, y = 0, relative = true}), { repeating = true })
	hl.bind("h", hl.dsp.window.resize({ x = -10, y = 0, relative = true}), { repeating = true })
	hl.bind("k", hl.dsp.window.resize({ x = 0, y = -10, relative = true}), { repeating = true })
	hl.bind("j", hl.dsp.window.resize({ x = 0, y = 10, relative = true}), { repeating = true })
	-- escape
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

-- Keybinds further down will be global again...

-- closeWindowBind:set_enabled(false)

hl.bind(hyper .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(hyper .. " + M", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(hyper .. " + P", hl.dsp.window.pseudo())

-- windows and workspaces overview

--hl.bind(hyper .. " + comma", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))

-- see also <url:#tn=^-- gui shell >

--hl.bind(hyper .. " + comma", hl.dsp.exec_cmd("rofi-windows.zsh"))

-- layout {{{3

local function set_layout(layout)
	local workspace = hl.get_active_special_workspace()
		or hl.get_active_workspace()
	if not workspace then
		return
	end
	if workspace.special then
		hl.workspace_rule({
			workspace = tostring(workspace.name),
			layout = layout,
		})
	else
		hl.workspace_rule({
			workspace = "name:" .. tostring(workspace.name),
			layout = layout,
		})
	end
end

hl.bind("MOD3 + tab", function()
	local workspace = hl.get_active_special_workspace()
	or hl.get_active_workspace()
	if not workspace then
		return
	end
	local layout = workspace.tiled_layout
	if layout == "monocle" then
		hl.workspace_rule({
			workspace = "name:" .. tostring(workspace.name),
			layout = "master",
		})
	else
		hl.workspace_rule({
			workspace = "name:" .. tostring(workspace.name),
			layout = "monocle",
		})
	end
end)

-- hyper-l
--     │
--     ├── m → master mode
--     │       ├── h → orientation left
--     │       ├── j → orientation bottom
--     │       ├── k → orientation top
--     │       ├── l → orientation right
--     │       ├── n → next master
--     │       ├── p → previous master
--     │       └── Esc
--     │
--     ├── d → dwindle mode
--     │       ├── v → toggle split
--     │       ├── x → swap split
--     │       └── Esc
--     │
--     ├── s → scrolling mode
--     │       ├── h → swap column left
--     │       ├── l → swap column right
--     │       ├── p → promote
--     │       ├── h/l → move layout
--     │       └── Esc
--     │
--     └── Esc

hl.bind(hyper .. " + SHIFT + l", hl.dsp.submap("layout"))

hl.define_submap("layout", function()
	hl.bind("M", function()
		set_layout("master")
		notify("Master: ← → ↑ ↓ orientation, n next, p previous")
		hl.dispatch(hl.dsp.submap("master"))
	end)
	hl.bind("T", function()
		set_layout("monocle")
		notify("Tabbed, monocle : n next, p previous")
		hl.dispatch(hl.dsp.submap("tabbed"))
	end)
	hl.bind("D", function()
		set_layout("dwindle")
		notify("Dwindle: t toggle split, x swap split")
		hl.dispatch(hl.dsp.submap("dwindle"))
	end)
	hl.bind("S", function()
		set_layout("scrolling")
		notify("Scrolling: ← → move column, h swap left, l swap right, p promote")
		hl.dispatch(hl.dsp.submap("scrolling"))
	end)
	hl.bind("G", function()
		notify("n next, p previous, f forward, b backward")
		hl.dispatch(hl.dsp.group.toggle())
		hl.dispatch(hl.dsp.submap("group"))
	end)
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

hl.define_submap("master", function()
	hl.bind("left", hl.dsp.layout("orientationleft"))
	hl.bind("right", hl.dsp.layout("orientationright"))
	hl.bind("up", hl.dsp.layout("orientationtop"))
	hl.bind("down", hl.dsp.layout("orientationbottom"))
	hl.bind("N", hl.dsp.layout("cyclenext"))
	hl.bind("P", hl.dsp.layout("cycleprev"))
	hl.bind("M", hl.dsp.layout("swapwithmaster master"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

hl.define_submap("tabbed", function()
	hl.bind("N", hl.dsp.layout("cyclenext"))
	hl.bind("P", hl.dsp.layout("cycleprev"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

hl.define_submap("dwindle", function()
	hl.bind("T", hl.dsp.layout("togglesplit"))
	hl.bind("X", hl.dsp.layout("swapsplit"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

hl.define_submap("scrolling", function()
	hl.bind("left", hl.dsp.layout("move -col"))
	hl.bind("right", hl.dsp.layout("move +col"))
	hl.bind("H", hl.dsp.layout("swapcol l"))
	hl.bind("L", hl.dsp.layout("swapcol r"))
	hl.bind("P", hl.dsp.layout("promote"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

hl.define_submap("group", function()
	hl.bind("N", hl.dsp.group.next())
	hl.bind("P", hl.dsp.group.prev())
	hl.bind("F", hl.dsp.group.move_window({ forward = false }))
	hl.bind("B", hl.dsp.group.move_window({ forward = true }))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

--hl.bind(hyper .. " + g", hl.dsp.layout("mfact exact 0.618"))

-- workspaces {{{3

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]

for i = 1, 9 do
	-- local key = i % 10 -- 10 maps to key 0
	local key = i
	hl.bind(super .. " + F" .. key,             hl.dsp.focus({ workspace = i }))
	hl.bind(super .. " + SHIFT + F" .. key,     hl.dsp.window.move({ workspace = i }))
end

-- x+n or x-n ; n = integer
-- e	Look on all monitors
-- m	Look on current monitor
-- r	Look on current monitor, including empty/nonexistent workspaces	[1 - …]

hl.bind(hyper .. " + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(hyper .. " + left",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(hyper .. " + next", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(hyper .. " + prior",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(super .. " + next", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(super .. " + prior",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(super  .. " + asciicircum", hl.dsp.focus({ last = true }))

hl.bind(super .. " + TAB", hl.dsp.focus({ workspace = "previous" }))

-- scratchpad {{{3

-- Example special workspace (scratchpad)

hl.bind("SHIFT + F12",         hl.dsp.workspace.toggle_special("shell"))
hl.bind("ALT + F12",         hl.dsp.workspace.toggle_special("calc"))

hl.bind("CONTROL + SHIFT + F12", hl.dsp.window.move({ workspace = "special:shell" }))
hl.bind("ALT + SHIFT + F12", hl.dsp.window.move({ workspace = "special:calc" }))

-- quit {{{3

-- see also <url:#tn=^-- gui shell >

-- hl.bind(hyper .. " + SHIFT + Q", hl.dsp.exec_cmd([[
-- command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'
-- ]]))

--hl.bind(hyper .. " + K", hl.dsp.exec_cmd("hyprlock"))

-- terminal {{{2

hl.bind(hyper .. " + Return", hl.dsp.exec_cmd("kitty --single-instance"))

hl.bind(super .. " + Return", hl.dsp.exec_cmd([[
kitty --single-instance --title kitty-dropdown
]]))

hl.bind(super .. " + dollar", hl.dsp.exec_cmd("footclient"))
hl.bind(hyper .. " + dollar", hl.dsp.exec_cmd("wezterm"))

hl.bind(hyper .. "+ t", hl.dsp.submap("terminal"))

hl.define_submap("terminal", function()
	hl.bind("K", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("kitty --single-instance"))
	end)
	hl.bind("A", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("alacritty"))
	end)
	hl.bind("F", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("footclient"))
	end)
	hl.bind("W", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("wezterm"))
	end)
	hl.bind("X", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("xterm"))
	end)
	hl.bind("U", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("urxvtc"))
	end)
	hl.bind("C", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("xfce4-terminal"))
	end)
	-- multiplexers
	hl.bind("T", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("run-tmux.sh"))
	end)
	hl.bind("O", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("run-tuios.sh"))
	end)
	hl.bind("Z", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("run-zellij.sh"))
	end)
	hl.bind("H", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("run-herdr.sh"))
	end)
	-- reset
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

-- launchers {{{2

-- see also <url:#tn=-- gui shell >

--hl.bind(hyper .. " + colon", hl.dsp.exec_cmd("hyprlauncher"))
--hl.bind(hyper .. " + colon", hl.dsp.exec_cmd("fuzzel"))

hl.bind(super .. " + ugrave", hl.dsp.exec_cmd("rofi-run.zsh"))

hl.bind(super .. " + colon", hl.dsp.exec_cmd("zshrun.sh"))
hl.bind(super .. " + equal", hl.dsp.exec_cmd("zshrunterm.sh"))

-- applications {{{2

hl.bind(super .. " + CONTROL + equal", hl.dsp.exec_cmd([[
kitty --single-instance --title calc calc
]]))

hl.bind(super .. " + SHIFT + T", hl.dsp.exec_cmd("kitty --single-instance btop"))
hl.bind(super .. " + CONTROL + M", hl.dsp.exec_cmd("zen-minuter.zsh"))

--hl.bind(super .. " + CONTROL + N", hl.dsp.exec_cmd("run-neovim-server.sh & sleep 2 ; run-neovim-qt-client.sh"))
hl.bind(super .. " + CONTROL + N", hl.dsp.exec_cmd("run-neovide.zsh"))

hl.bind(super .. " + CONTROL + section", hl.dsp.exec_cmd("run-vifm.zsh"))
hl.bind(super .. " + CONTROL + F", hl.dsp.exec_cmd("luciole || dolphin || thunar || caja || pcmanfm"))
hl.bind(super .. " + SHIFT + F", hl.dsp.exec_cmd("kitty --single-instance spf ~/racine"))

hl.bind(super .. " + CONTROL + I", hl.dsp.exec_cmd("gwenview"))

hl.bind(super .. " + CONTROL + Q", hl.dsp.exec_cmd("ram-cache.sh qutebrowser"))
hl.bind(super .. " + CONTROL + L", hl.dsp.exec_cmd("ram-cache.sh ladybird"))
hl.bind(super .. " + CONTROL + W", hl.dsp.exec_cmd("ram-cache.sh waterfox"))
hl.bind(super .. " + CONTROL + Z", hl.dsp.exec_cmd("ram-cache.sh zen-browser"))
hl.bind(super .. " + CONTROL + V", hl.dsp.exec_cmd("ram-cache.sh vieb"))

hl.bind(super .. " + CONTROL + T", hl.dsp.exec_cmd("tradingview"))

hl.bind(super .. " + CONTROL + Y", hl.dsp.exec_cmd("run-freetube.sh"))

--hl.bind(hyper .. " + X", hl.dsp.exec_cmd("passmenu.bash"))
hl.bind(hyper .. " + X", hl.dsp.exec_cmd("pass-rofi.bash"))

-- run ALL favorites

hl.bind(super .. " + CONTROL + A", hl.dsp.exec_cmd("hypr-run-favorites.zsh"))

-- screen {{{2

hl.bind(hyper .. "+ s", hl.dsp.submap("screen"))

hl.define_submap("screen", function()
	hl.bind("s", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("screenshot.sh &> ~/log/screenshot.log"))
	end)
	hl.bind("0", hl.dsp.exec_cmd("brightnessctl set 100%"))
	hl.bind("up", hl.dsp.exec_cmd("brightnessctl set +5%"))
	hl.bind("down", hl.dsp.exec_cmd("brightnessctl set 5%-"))
	hl.bind("right", hl.dsp.exec_cmd("brightnessctl set +10%"))
	hl.bind("left", hl.dsp.exec_cmd("brightnessctl set 10%-"))
	hl.bind("N", hl.dsp.exec_cmd("dms ipc call night toggle"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

---- color picher

hl.bind(hyper .. "+ i", hl.dsp.exec_cmd("hyprpicker -a -f hex"))

-- wallpaper {{{2

hl.bind(hyper .. "+ w", hl.dsp.submap("wallpaper"))

hl.define_submap("wallpaper", function()
	hl.bind("L", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("less-log.sh +G ~/log/wallpaper.log"))
	end)
	hl.bind("E", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("eval-wallpaper.zsh &>> ~/log/eval-wallpaper.log"))
	end)
	hl.bind("R", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("pkill -10 -f wallpaper.zsh"))
	end)
	hl.bind("N", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("pkill -12 -f wallpaper.zsh"))
	end)
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

-- notifications {{{2

-- see noctalia and dms bindings

-- mako {{{3

--hl.bind(super .. " + F..", hl.dsp.exec_cmd("makoctl reload"))

-- hl.bind(super .. " + F..", hl.dsp.exec_cmd("makoctl history | rofi -dmenu"))
-- hl.bind(super .. " + F..", hl.dsp.exec_cmd("makoctl restore"))
-- hl.bind(super .. " + F..", hl.dsp.exec_cmd("makoctl dismiss --all"))

-- dunst {{{3

-- hl.bind(super .. " + F..", hl.dsp.exec_cmd("dunstctl history-pop"))
-- hl.bind(super .. " + F..", hl.dsp.exec_cmd("dunstctl close-all"))

-- clipboard {{{2

hl.bind(super .. " + ccedilla", hl.dsp.exec_cmd("rofi-cliphist.sh"))
hl.bind(hyper .. " + ccedilla", hl.dsp.exec_cmd("copyq toggle"))

-- keyboard {{{2

-- multimedia {{{2

-- mpc {{{3

hl.bind(hyper .. "+ SPACE", hl.dsp.submap("mpc"))

hl.define_submap("mpc", function()
	hl.bind("M", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd([[
		kitty --single-instance --title pulsemixer pulsemixer
		]]))
	end)
	hl.bind("SHIFT + M", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd([[
		kitty --single-instance --title pulsemixer pipemixer
		]]))
	end)
	hl.bind("W", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd([[
		kitty --single-instance --title wiremix wiremix
		]]))
	end)
	hl.bind("V", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("pavucontrol-qt"))
	end)
	hl.bind("Y", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprpwcenter"))
	end)
	hl.bind("H", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("helvum"))
	end)
	hl.bind("T", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("kitty --single-instance --title ncmpcpp ncmpcpp"))
	end)
	hl.bind("R", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("kitty --single-instance --title rmpc rmpc"))
	end)
	hl.bind("C", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("noctalia msg panel-toggle control-center media"))
	end)
	hl.bind("space", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc toggle"))
	end)
	hl.bind("N", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc next"))
	end)
	hl.bind("P", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc prev"))
	end)
	hl.bind("backspace", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc -q seek 0:0"))
	end)
	hl.bind("F", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc seek +1:00"))
	end)
	hl.bind("B", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("mpc seek -1:00"))
	end)
	hl.bind("E", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("eval-song.zsh"))
	end)
	hl.bind("up", hl.dsp.exec_cmd("pamixer --increase 5"))
	hl.bind("down", hl.dsp.exec_cmd("pamixer --decrease 5"))
	hl.bind("right", hl.dsp.exec_cmd("pamixer --increase 10"))
	hl.bind("left", hl.dsp.exec_cmd("pamixer --decrease 10"))
	hl.bind("prior", hl.dsp.exec_cmd("pamixer --increase 10"))
	hl.bind("next", hl.dsp.exec_cmd("pamixer --decrease 10"))
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("return", hl.dsp.submap("reset"))
end)

-- Laptop multimedia keys for volume and LCD brightness

-- hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
-- hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
-- hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
-- hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
-- hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
-- hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- mouse bindings {{{1

-- Move/resize windows with super + LMB/RMB and dragging

hl.bind(super .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(super .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Scroll through existing workspaces with mainMod + scroll

hl.bind(super .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(super .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- hl.bind(hyper .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
-- hl.bind(hyper .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- misc {{{1

hl.config({
	misc = {
		force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
		},
	debug = {
		disable_logs = false,
	},
})

-- host specific {{{1

if hostname == "galaxy" then
	hl.monitor({
		output   = "",
		mode     = "preferred",
		position = "auto",
		scale    = "1.0",
	})
elseif hostname == "outerspace" then
	hl.device({
		name = "sigmachip-hp-wired-keyboard",
		kb_layout  = "belge-meta-super-hyper,be,us",
		kb_variant = "",
		kb_model   = "",
		kb_options = "",
		kb_rules   = "",
	})
	hl.device({
		name = "at-translated-set-2-keyboard",
		kb_layout  = "be",
		kb_variant = "",
		kb_model   = "chromebook",
		kb_options = "",
		kb_rules   = "",
	})
	hl.monitor({
		output   = "",
		mode     = "preferred",
		position = "auto",
		scale    = "1.2",
	})
	hl.workspace_rule({
		workspace = "1",
		monitor = 0,
		default = true,
	})
	hl.workspace_rule({
		workspace = "2",
		monitor = 0,
		default = true,
	})
	hl.workspace_rule({
		workspace = "3",
		monitor = 0,
		default = true,
	})
	hl.workspace_rule({
		workspace = "5",
		monitor = 0,
		default = true,
	})
	hl.workspace_rule({
		workspace = "5",
		monitor = 1,
		default = true,
	})
	hl.workspace_rule({
		workspace = "8",
		monitor = 1,
		default = true,
	})
	hl.window_rule({
		match = {
			class = "org.qutebrowser.qutebrowser",
		},
		workspace = "2",
	})

elseif hostname == "mandala" then
	hl.config({
		input = {
			numlock_by_default = false,
		}
	})
	hl.monitor({
		output   = "",
		mode     = "preferred",
		position = "auto",
		scale    = "1.2",
	})
end

-- gui shell {{{1

-- noctalia {{{2

-- see command : noctalia msg --help
--
-- other ideas
--
-- noctalia msg config-reload
-- noctalia msg nightlight-toggle
-- noctalia msg plugins list
-- noctalia msg plugins source list

if hl.dsp.exec_cmd("pgrep -af noctalia >/dev/null") then
	hl.bind(hyper .. " + ugrave", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
	hl.bind(hyper .. " + mu", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
	hl.bind(hyper .. " + Z", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
	hl.bind(hyper .. " + B", hl.dsp.exec_cmd("noctalia msg bar-toggle"))
	hl.bind(hyper .. " + D", hl.dsp.exec_cmd("noctalia msg dock-toggle"))
	hl.bind(super .. " + Backspace", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
	hl.bind(hyper .. " + C", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
	hl.bind(hyper .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center notifications"))
	hl.bind(hyper .. " + L", hl.dsp.exec_cmd("noctalia msg nightlight-toggle"))
	hl.bind(hyper .. " + SHIFT + D", hl.dsp.exec_cmd("noctalia msg notification-dnd-toggle"))
	hl.bind(super .. " + F12", hl.dsp.exec_cmd("noctalia msg notification-clear-active"))
	hl.bind(hyper .. " + K", hl.dsp.exec_cmd("noctalia msg session lock"))
	hl.bind(hyper .. " + Q", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
end

-- dms : dankmaterialshell {{{2

-- see command : dms ipc list
--
-- other ideas
--
-- dms ipc call systemupdater toggle

if hl.dsp.exec_cmd("pgrep -af 'dms run' >/dev/null") then
	hl.bind(hyper .. " + F1", hl.dsp.exec_cmd("dms ipc call hypr toggleBinds"))
	hl.bind(hyper .. " + H", hl.dsp.exec_cmd("dms ipc call hypr toggleBinds"))
	hl.bind(hyper .. " + ugrave", hl.dsp.exec_cmd("dms ipc call control-center toggle "))
	hl.bind(hyper .. " + mu", hl.dsp.exec_cmd("dms ipc call launcher toggle"))
	hl.bind(hyper .. " + D", hl.dsp.exec_cmd("dms ipc call settings toggle"))
	hl.bind(hyper .. " + SHIFT + D", hl.dsp.exec_cmd("dms ipc call settings toggleWith dankbar_widgets"))
	hl.bind(hyper .. " + B", function()
		hl.dispatch(hl.dsp.exec_cmd("dms ipc call bar toggle index 0"))
		hl.dispatch(hl.dsp.exec_cmd("dms ipc call bar toggle index 1"))
	end)
	hl.bind(hyper .. " + C", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
	hl.bind(hyper .. " + N", hl.dsp.exec_cmd("dms ipc call notifications toggle"))
	hl.bind(super .. " + F12", hl.dsp.exec_cmd("dms ipc call notifications clearAll"))
	--hl.bind(hyper .. " + Q", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
	hl.bind(hyper .. " + Q", hl.dsp.exec_cmd("dms-login-power-menu.sh"))
end

-- send a notification
-- dms ipc call toast info "Hello from Hyprland"
-- dms ipc call toast warn "Disk space low"
-- dms ipc call toast error "Something failed"

-- require {{{3

require("dms.colors")
require("dms.layout")
require("dms.outputs")
