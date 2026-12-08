{...}: {
  flake.modules.homeManager.fish = {pkgs, ...}: {
    programs.fish = {
      enable = true;
      shellAliases = {
        ls = "eza --icons=auto";
        ll = "eza --long --header --git --icons=auto";
        la = "eza --all --long --header --git --icons=auto";
        lt = "eza --tree --icons=auto";
        gs = "git status -sb";
        gd = "git diff";
        gds = "git diff --staged";
        gl = "git log --oneline --graph --decorate -15";
        ga = "git add";
        gc = "git commit";
        gp = "git push";
        fr = "rm -rf";
      };
      functions.rm = {
        description = "Refuse recursive force removal of filesystem root entries";
        body = ''
          set -l force_recursive false
          set -l root_entry false

          for arg in $argv
            if test "$arg" = -rf -o "$arg" = -fr
              set force_recursive true
            end
            # Fish expands /* before calling this function, so check for paths
            # that are direct children of / as well as a literal / argument.
            if string match -rq '^/[^/]+/?$' -- "$arg"; or test "$arg" = /
              set root_entry true
            end
          end

          if test $force_recursive = true -a $root_entry = true
            ${pkgs.figlet}/bin/figlet -f "ANSI Shadow" "u need to sleep"
            return 1
          end

          command rm $argv
        '';
      };
      interactiveShellInit = ''
        set -g fish_greeting

        bind ctrl-backspace backward-kill-path-component
        bind alt-backspace backward-kill-path-component
        bind ctrl-l 'printf "\\e[3J\\e[H\\e[2J"; commandline -f repaint'
      '';
    };

    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    home.packages = with pkgs; [eza figlet];
  };

  flake.modules.homeManager.fish-laptop = {
    programs.fish.shellAliases.n = "nvim";
    programs.fish.functions.mp3 = {
      description = "Download a URL as a high-quality MP3 with track tags and square cover art";
      body = ''
        if test (count $argv) -ne 1
          echo "Usage: mp3 <URL>" >&2
          return 2
        end

        yt-dlp \
          --cookies-from-browser "firefox:/home/retsudev/.config/zen/v6k7apud.Default Profile" \
          --extractor-args "youtube:player_js_variant=tv" \
          --no-playlist \
          --output "%(title)s.%(ext)s" \
          --extract-audio \
          --audio-format mp3 \
          --audio-quality 0 \
          --embed-metadata \
          --embed-thumbnail \
          --convert-thumbnails jpg \
          --ppa "EmbedThumbnail+ffmpeg_o:-vf scale=640:640:force_original_aspect_ratio=increase,crop=640:640 -c:v mjpeg" \
          $argv
      '';
    };
    programs.fish.functions."cpp-parallel" = {
      description = "Enter the parallel C++ development shell";
      body = "nix develop /home/retsudev/nix-config#parallel-cpp $argv";
    };
  };
}
