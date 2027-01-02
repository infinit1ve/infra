{ config, pkgs, darwin, lib, inputs, ... }:
let

  homeDir = if darwin then "/Users/infinitive" else "/home/infinitive";

in {

  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  home.username = "infinitive";
  home.homeDirectory = lib.mkForce (homeDir);

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    helmfile
    neovim
    nixos-anywhere
    colmena
    ssh-to-age
    sops
    age
    git
    gitleaks
    btop
    fastfetch
    kubectl
    kubectl-cnpg
    kubernetes-helm
    fortune
    cowsay
    lolcat
    rclone
    nerd-fonts.jetbrains-mono
  ];

  home.file = {
    ".config/linearmouse/linearmouse.json" = {
      enable = darwin;
      source = ./dotfiles/linearmouse.json;
    };
    # ---- Hyprland ----
    ".config/hypr/hyprland.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/hyprland.lua;
    };
    ".config/hypr/animations.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/animations.lua;
    };
    ".config/hypr/input.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/input.lua;
    };
    ".config/hypr/keybinds.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/keybinds.lua;
    };
    ".config/hypr/look.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/look.lua;
    };
    ".config/hypr/vars.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/vars.lua;
    };
    ".config/hypr/windows.lua" = {
      enable = !darwin;
      source = ./dotfiles/hypr/windows.lua;
    };
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs = {
    # Let Home Manager install and manage itself.
    home-manager.enable = true;

    ghostty = {
      enable = true;
      package = if darwin then null else pkgs.ghostty;
      enableZshIntegration = true;
      settings = {
        font-size = 16;
        font-family = "JetBrainsMono Nerd Font Mono";
        theme = "hazyland";
        background-opacity = 0.85;
        background-blur = if darwin then "macos-glass-regular" else true;
        window-padding-x = 16;
        window-padding-y = 16;
        macos-titlebar-style = "hidden";
      };
    };

    aerospace = {
      enable = darwin;
      launchd.enable = true;
      settings = lib.importTOML ./dotfiles/aerospace.toml;
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
      settings = lib.importTOML ./dotfiles/starship.toml;
    };

    zsh = {
      enable = true;
      shellAliases = {
        k = "kubectl";
        ha = "helmfile apply";
        hs = "helmfile sync";
        nd = "nix develop -c zsh";
      };
      autosuggestion = {
        enable = true;
        strategy = [
          "history"
          "completion"
        ];
      };
      enableCompletion = true;
      syntaxHighlighting.enable = true;
      initContent = ''
        export SOPS_AGE_KEY_FILE="$HOME/.config/sops/age/keys.txt"
        zmodload zsh/zpty
        eval "$(direnv hook zsh)"
      '';
    };

    kubecolor = {
      enable = true;
      enableAlias = true;
      enableZshIntegration = true;
    };

    direnv = {
      enable = true;
      silent = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };

    zed-editor = {
      enable = true;
      userSettings = lib.importJSON ./dotfiles/zed.json;
    };

    git = {
      enable = true;
      settings = {
        user.name = "Maksym Tarashchan";
        user.email = "contact@infinitive.cc";
        branch.autosetuprebase = "always";
        color.ui = true;
        core.askPass = ""; # needs to be empty to use terminal for ask pass
        credential.helper = "store";
        github.user = "infinit1ve";
        push.default = "tracking";
        init.defaultBranch = "main";
      };
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "Host *" = {
          AddKeysToAgent = "yes";
          StrictHostKeyChecking = "accept-new";
        };
        "Host *-nix" = {
          User = "root";
          IdentityFile = "~/.ssh/id_ed25519_sk_primary";
          IdentitiesOnly = "yes";
          IdentityAgent = "none";
          SecurityKeyProvider = "internal";
          ControlMaster = "auto";
          ControlPath = "~/.ssh/sockets/%r@%h:%p";
          ControlPersist = "10m";
        };
      };
    };

    gh.enable = true;

    rofi = {
      enable = !darwin;
    };

    zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.default.presets = {
        catppuccin = {
          enable = false;
          flavor = "Mocha";
          accent = "Mauve";
        };
        betterfox.enable = true;
        arkenfox.enable = true;
      };
    };
  };
}
