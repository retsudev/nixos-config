{...}: {
  flake.modules.homeManager.workflow-tools = {
    pkgs,
    ...
  }: {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "retsudev";
          email = "gamershpw@gmail.com";
        };
        init.defaultBranch = "main";
        credential.helper = "store";
      };
    };

    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          name = "retsudev";
          email = "gamershpw@gmail.com";
        };
        ui.editor = "nvim";
        ui.default-command = "log";
      };
    };

    programs.lazygit = {
      enable = true;
      settings.os.editPreset = "nvim";
    };

    programs.yazi = {
      enable = true;
      enableFishIntegration = true;
      plugins.wl-clipboard = pkgs.yaziPlugins.wl-clipboard;
      keymap.mgr.prepend_keymap = [
        {
          on = "<C-y>";
          run = "plugin wl-clipboard";
          desc = "Copy selected files to system clipboard";
        }
      ];
      settings.mgr = {
        show_hidden = true;
        sort_by = "natural";
        sort_dir_first = true;
      };
    };
  };
}
