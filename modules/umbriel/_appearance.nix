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
