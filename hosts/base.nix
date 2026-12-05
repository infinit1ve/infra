{ pkgs, ...} :
{
  environment.systemPackages = with pkgs; [
    beeper
    bitwarden-desktop
    discord
    discordo
    firefox
    tailscale
    zed-editor
    feishin
    prismlauncher

    tailscale
    openssh
    libfido2
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
}
