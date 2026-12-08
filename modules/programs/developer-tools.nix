{...}: {
  flake.modules.homeManager.developer-tools = {pkgs, ...}: {
    programs.lazygit = {
      enable = true;
      settings.os.editPreset = "nvim";
    };

    home.packages = with pkgs; [
      gcc
      alejandra
      statix
      deadnix
      cmake
      ninja
      rustc
      cargo
      rustfmt
      clippy
      rustlings
      jdk21
      maven
      gradle
      ant
      lua
      luarocks
      stylua
      live-server
      nodejs
      typescript
      prettier
      zed-editor
    ];
  };
}
