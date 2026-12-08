{...}: {
  flake.modules.homeManager.workflow-tools = {config, ...}: {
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
        ui.editor = config.home.sessionVariables.EDITOR or "nvim";
        ui.default-command = "log";
      };
    };
  };
}
