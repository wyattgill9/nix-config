_: {
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";
    extraConfig = ''
      local fileManager = "thunar"
      local mainMod     = "SUPER"
      local menu        = "hyprlauncher"
      local shot        = "hyprscreenshot -n"
      local terminal    = "ghostty"
      local screen      = "desc:ASUSTek COMPUTER INC VG279QM R8LMQS123686"

      hl.monitor({ output = screen, mode = "1920x1080@240", position = "1440x740", scale = 1 })

      hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("fcitx5 -d")
      end)

      for i = 1, 6 do
        hl.workspace_rule({ workspace = tostring(i), monitor = screen })
        hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
        hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
      end
      hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1", default = true })

      hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd(menu))
      hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
      hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
      hl.bind(mainMod .. " + C", hl.dsp.window.close())
      hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
      hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
      hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
      hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
      hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
      hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
      hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
      hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
      hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
      hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
      hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
      hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

      -- Screenshots land in $XDG_SCREENSHOTS_DIR or ~/Pictures/Screenshots.
      hl.bind("Print", hl.dsp.exec_cmd(shot)) -- select + annotate
      hl.bind("SHIFT + Print", hl.dsp.exec_cmd(shot .. " -m DP-1 --action copy,save")) -- main monitor
      hl.bind("CTRL + Print", hl.dsp.exec_cmd(shot .. " -a --action copy,save")) -- all monitors
      hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(shot .. " -d round,shadow")) -- select, decorated

      hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

      hl.config({
        general = {
          border_size = 2,
          gaps_in = 5,
          gaps_out = 20,
          layout = "dwindle",
          col = {
            active_border = { colors = { "rgba(6a6e80ff)", "rgba(8bc1e5ee)" }, angle = 45 },
            inactive_border = "rgba(1b1b2caa)",
          },
        },
        input = {
          follow_mouse = 1,
          sensitivity = 0,
          accel_profile = "flat",
          touchpad = { natural_scroll = false },
        },
        decoration = {
          active_opacity = 1.0,
          blur = { enabled = true, passes = 1, size = 5, vibrancy = 0.2 },
        },
        animations = { enabled = true },
      })

      hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
      hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
      hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
      hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
      hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

      hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
      hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
      hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
      hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
      hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
      hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
      hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
      hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
      hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
      hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
      hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
      hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
      hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
      hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
      hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
      hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

      hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })
      hl.window_rule({
        match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
        no_focus = true,
      })
    '';
  };
}
