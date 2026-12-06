{ inputs, pkgs, ... }:
{
  home.username = "jesse";
  home.homeDirectory = "/home/jesse";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;

  # alacritty
  programs.alacritty = {
    enable = true;
    settings = {
      font.size = 12.0;
      window.opacity = 0.9;
    };
  };

  # hyprland
  xdg.configFile."hypr" = {
    source = inputs.hypr;
    recursive = true; # # this will make new files writeable in ~/.config/hypr
  };

  # zsh
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      update = "sudo nixos-rebuild switch --flake";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";

    initContent = ''
      PS1='%F{cyan}%n@%m%f %F{yellow}%~%f %# '
    '';
  };

  programs.tmux = {
    enable = true;
    baseIndex = 1;
    mouse = true;
    terminal = "tmux-256color";

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator
    ];

    extraConfig = ''
      bind h split-window -v -c "#{pane_current_path}" 
      bind v split-window -h -c "#{pane_current_path}" 
      bind-key x kill-pane
    '';
  };

  # Configuration for lua formattiong
  xdg.configFile."stylua.toml".text = ''
    indent_type = "Spaces"
    indent_width = 2
  '';

  # neovim
  xdg.configFile."nvim" = {
    source = inputs.nvim-config;
    recursive = true;
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [
      "--cmd cd"
    ];
  };
  
}
