{
  appearance = {
    border_width = 0;
    corner_radius = 16;
    shadow.enabled = false;
    title_bar.font = "JetBrains Mono 10";
    tab_bar.font = "JetBrains Mono 10";

    blur = {
      enabled = true;
      radius = 8;
      passes = 2;
      brightness = 0.75;
      contrast = 1.0;
      noise = 0.0117;
      optimized = true;
    };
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
      match.app_id = "^kitty$";
      opacity = 0.93;
      blur = true;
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
