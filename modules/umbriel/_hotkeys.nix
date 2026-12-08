{
  lib,
  pkgs,
  workspaces,
  ...
}: let
  terminal = lib.getExe pkgs.kitty;
  fileManager = lib.getExe pkgs.yazi;
  spawn = command: {
    action = "spawn ${command}";
    repeat = false;
  };
  locked = command: (spawn command) // {allow_when_locked = true;};
  repeatingLocked = command: (locked command) // {repeat = true;};
  workspaceBinds = lib.listToAttrs (lib.concatMap (workspace: let
      key =
        if workspace == "10"
        then "0"
        else workspace;
    in [
      (lib.nameValuePair "Mod+${key}" "workspace-switch --name ${workspace}")
      (lib.nameValuePair "Mod+Shift+${key}" "window-move-to-workspace --name ${workspace}")
    ])
    workspaces);
in
  {
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    "Mod+Shift+Q" = {
      action = "window-kill";
      repeat = false;
    };
    "Mod+Escape" = {
      action = "session-quit";
      repeat = false;
    };

    "Mod+T" = spawn terminal;
    "Mod+W" = spawn "zen";
    "Mod+E" = spawn "${terminal} -e ${fileManager}";
    "Mod+Shift+E" = spawn "ski";

    "Mod+Shift+R" = spawn "serpantinum reload";
    "Mod+Space" = spawn "serpantinum msg toggle launcher";
    "Mod+Shift+Space" = spawn "serpantinum msg toggle system";
    "Mod+B" = spawn "serpantinum msg toggle system";
    "Mod+M" = spawn "serpantinum msg toggle music";
    "Mod+P" = spawn "serpantinum msg toggle wallpaper";
    "Mod+D" = spawn "serpantinum msg toggle calendar";
    "Mod+N" = spawn "serpantinum msg toggle network";
    "Mod+V" = spawn "serpantinum msg toggle clipboard";
    "Mod+Slash" = spawn "serpantinum msg toggle settings";

    "Mod+S" = locked "serpantinum screenshot";
    "Mod+Shift+S" = locked "serpantinum screenshot --full";
    "Mod+Shift+L" = locked "serpantinum lock";
    "XF86PowerOff" = locked "serpantinum lock";
    "XF86MonBrightnessDown" = repeatingLocked "serpantinum brightness lower";
    "XF86MonBrightnessUp" = repeatingLocked "serpantinum brightness raise";
    "XF86AudioMicMute" = locked "serpantinum volume mic-toggle";
    "XF86AudioMute" = locked "serpantinum volume mute-toggle";
    "XF86AudioLowerVolume" = repeatingLocked "serpantinum volume lower";
    "XF86AudioRaiseVolume" = repeatingLocked "serpantinum volume raise";
  }
  // workspaceBinds
