{...}: {
  flake.modules.homeManager.umbriel = {
    lib,
    pkgs,
    ...
  }: let
    workspaces = builtins.genList (index: toString (index + 1)) 5;
    layout = import ./_layout.nix {inherit lib pkgs;};
    settings =
      layout
      // import ./_input.nix
      // import ./_appearance.nix
      // {
        general = {
          mod_key = "Super";
          xwayland = true;
          focus_on_activate = false;
          show_cheatsheet = false;

          # Serpantinum itself is started by the existing Home Manager user service.
          autostart = ["Throne" "serpantinum lock"];
        };

        output.DP-1.workspaces = workspaces;

        # Keep the same named shortcuts on outputs that use dynamic workspaces.
        workspace = map (name: {inherit name;}) workspaces;

        keybinds = layout.keybinds // (import ./_hotkeys.nix {inherit lib pkgs workspaces;});
      };
  in {
    xdg.configFile."umbriel/config.toml".source =
      (pkgs.formats.toml {}).generate "umbriel-config.toml" settings;
  };
}
