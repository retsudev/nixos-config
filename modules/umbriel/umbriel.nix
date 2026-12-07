{...}: {
  flake.modules.homeManager.umbriel = {
    lib,
    pkgs,
    ...
  }: {
    xdg.configFile."umbriel/config.toml".source =
      (pkgs.formats.toml {}).generate "umbriel-config.toml" (import ./_settings {inherit lib pkgs;});
  };
}
