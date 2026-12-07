args @ {...}: let
  workspaces = builtins.genList (index: toString (index + 1)) 10;
  layout = import ./layout.nix args;
in
  layout
  // import ./input.nix
  // import ./appearance.nix
  // {
    general = {
      mod_key = "Super";
      xwayland = true;
      focus_on_activate = false;
      show_cheatsheet = false;

      # Serpantinum itself is started by the existing Home Manager user service.
      autostart = ["Throne" "serpantinum lock"];
    };

    # Named workspaces keep all ten shortcuts usable on every output, even
    # when the workspaces are empty. Umbriel chooses the output mode and position.
    workspace = map (name: {inherit name;}) workspaces;

    keybinds = layout.keybinds // (import ./hotkeys.nix (args // {inherit workspaces;}));
  }
