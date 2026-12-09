{
  lib,
  pkgs,
  ...
}: let
  jq = lib.getExe pkgs.jq;
  cycleColumnWidth = lib.concatStringsSep " && " [
    "umbriel workspaces --json | ${jq} -e 'any(.[]; .focused and .layout == \"scrolling\")' >/dev/null"
    "umbriel focused-window --json | ${jq} -e '.floating == false' >/dev/null"
    "umbriel msg window-cycle-primary-extent"
  ];
in {
  layout = {
    mode = "scrolling";
    gap = 6;
    struts = {
      top = 10;
      right = 10;
      bottom = 10;
      left = 10;
    };

    # Umbriel cycles in ascending order and wraps. New columns start at 0.5.
    extent_presets = [0.33 0.5 0.66 1.0];
    scrolling = {
      default_extent_fraction = 0.5;
      center_underfull_strip = true;
      center_focused = "never";
    };
  };

  keybinds = {
    "Mod+L" = {
      action = "workspace-set-layout toggle scrolling dwindle";
      repeat = false;
    };
    "Mod+R" = {
      action = "spawn ${cycleColumnWidth}";
      repeat = false;
    };
    "Mod+Tab" = {
      action = "overview-toggle";
      repeat = false;
    };
    "Mod+F" = {
      action = "window-toggle-floating";
      repeat = false;
    };
    "Mod+Ctrl+F" = {
      action = "window-toggle-fullscreen";
      repeat = false;
    };
    "Mod+Shift+F" = {
      action = "window-toggle-fullscreen";
      repeat = false;
    };

    "Mod+Left" = "window-focus-left";
    "Mod+Right" = "window-focus-right";
    "Mod+Up" = "window-focus-up";
    "Mod+Down" = "window-focus-down";
    "Mod+Ctrl+Left" = "window-swap-left";
    "Mod+Ctrl+Right" = "window-swap-right";
    "Mod+Ctrl+Up" = "window-swap-up";
    "Mod+Ctrl+Down" = "window-swap-down";
    "Mod+Shift+Left" = "window-modify-primary-extent -0.1";
    "Mod+Shift+Right" = "window-modify-primary-extent 0.1";
    "Mod+Shift+Up" = "window-modify-secondary-extent -0.05";
    "Mod+Shift+Down" = "window-modify-secondary-extent 0.05";

    "Mod+Shift+Comma" = "layout-scroll-left";
    "Mod+Shift+Period" = "layout-scroll-right";
    "Mod+Comma" = {
      action = "window-consume-or-expel-left";
      repeat = false;
    };
    "Mod+Period" = {
      action = "window-consume-or-expel-right";
      repeat = false;
    };
  };
}
