{inputs, ...}: {
  flake.modules.homeManager.desktop-apps = {pkgs, ...}: {
    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
      gtk.enable = true;
      x11.enable = true;
    };

    home.packages = with pkgs; [
      wordcraft
      mpv
      aseprite
      obsidian
      vesktop
      adwaita-icon-theme
      cliphist
      nerd-fonts.symbols-only
      (inputs.chatgpt-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ [pkgs.tpm2-tss];
      }))
    ];
  };
}
