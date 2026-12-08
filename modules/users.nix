{ pkgs, inputs, ... }:
{
  users.defaultUserShell = pkgs.fish;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.chethan = {
    isNormalUser = true;
    description = "chethan";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      # shell tools
      oh-my-posh # theme the fish prompt
      starship # The minimal, blazing-fast, and infinitely customizable prompt for any shell!
      fishPlugins.done # get exit codes
      fishPlugins.fzf-fish # fzf integration for fish shell
      zoxide # better cd
      eza # ls alt

      # files
      fd # better find command
      fzf # fuzzy find tool
      yazi # neovim style tui file explorer
      tree # get the tree view of the files

      # notes and documents
      obsidian # an extensive document and note taking software
      zathura # pdf reader

      # LaTeX
      texliveFull
      texlab

      # utils
      ripgrep # better grep tool
      unzip # to extract zip files
      unrar # to extract winrar files
      lsd # prettier ls command
      gh # cli tool to manage github
      fastfetch # prints basic info on the system and its status
      killall # uses name of the program to kill all the instance of the program running
      awww # wallpaper engine for wayland
      file # give the file info

      # CLI tolls
      feh # image viewer
      chafa # image viewer in terminal
      bat # better cat
      peaclock # tui clock
      jq # json parsing tool
      libnotify # library for notification tools

      # Compilers and language tools(lsp, debugger, build tools, etc.)

      #C/C++
      clang-tools
      cmake # configuration tools C/C++ language
      ninja # build tool for C/C++ (alternative to make)
      inputs.raddebugger.packages.${pkg.stdenv.hostPlatform.system}.default # debugger

      #nix
      nil # nix lsp
      nixd # ...
      nh
      mcp-nixos

      # json
      vscode-json-languageserver
      # python
      python3
      pyright
      # haskell
      ghc
      haskell-language-server
      # ides and editors
      zed-editor
      vscode
      # (blender.override { cudaSupport = true; })

      # social
      discord # Social Connectivity Software with channels

      # kdePackages.kdenlive
      gimp # Image editing software
      inkscape # svg editor
      drawy # whiteboard

      # Browser
      chromium # base chromium browser

      # ai tools
      antigravity-cli

      #netscope
      inputs.netscope.packages.${pkgs.stdenv.hostPlatform.system}.default

    ];
  };
}
