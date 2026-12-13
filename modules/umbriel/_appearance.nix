{
  appearance = {
    border_width = 0;
    corner_radius = 16;
    drag_opacity = 1.0;
    shadow.enabled = false;
    title_bar.font = "JetBrains Mono 10";
    tab_bar.font = "JetBrains Mono 10";
    blur.enabled = false;
  };

  animation = {
    beziers = {
      smoothWindow = [0.16 0.77 0.33 1.0];
      smoothIn = [0.12 0.8 0.39 1.0];
      smoothOut = [0.4 0.0 0.6 1.0];
    };
    windows_in = {
      style = "popin";
      scale = 0.7;
      duration_ms = 500;
      curve = "smoothIn";
    };
    windows_out = {
      style = "popin";
      scale = 0.1;
      duration_ms = 600;
      curve = "smoothOut";
    };
    windows_move = {
      duration_ms = 500;
      curve = "smoothWindow";
    };
    windows_resize = {
      duration_ms = 500;
      curve = "smoothWindow";
    };
    windows_drag.physics = true;
    workspaces = {
      style = "slide";
      duration_ms = 500;
      curve = "smoothWindow";
    };
    layers = {
      enabled = true;
      duration_ms = 500;
      curve = "smoothWindow";
    };
    dialogs.dim = 0.0;
    dim_unfocused.enabled = false;
    scratchpad = {
      blur = false;
      dim = 0.0;
    };
    windows_opacity.enabled = false;
  };

  overview = {
    background_blur = false;
    workspace_wallpaper = false;
  };
  colors.overview = {
    background_tint = "#00000000";
    workspace_background = "#00000000";
  };

  window_rule = [
    {
      match.app_id = "^ski-chooser$";
      default_floating = true;
      default_position = {
        anchor = "center";
        x = 0;
        y = 0;
      };
    }
    {
      match.app_id = "^zen$";
      default_maximize = true;
    }
    {
      match = {
        app_id = "^md[.]Obsidian$";
        title = ".+ - .+ - Obsidian .+";
      };
      default_floating = true;
      shadow = false;
      border_width = 0;
    }
  ];
}
