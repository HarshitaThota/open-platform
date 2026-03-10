# Shared darwin system configuration
{
  pkgs,
  lib,
  self,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    git
    gh
    curl
    jq
    yq
    ripgrep
    tree
    lazygit
    gcc
    gnumake
    claude-code
    bun
    starship
    nixfmt-rfc-style
    prettierd
    stylua
    direnv
    tailscale
    tldr
    uv
    just
    watchexec
    sd
    xh
  ];

  services.tailscale.enable = true;

  # dnsmasq for local k8s wildcard DNS
  services.dnsmasq.enable = true;
  services.dnsmasq.addresses = {
    "dev.test" = "192.168.64.3"; # Replace with your actual Colima IP
  };

  nix.settings.experimental-features = "nix-command flakes";
  system.configurationRevision = self.rev or self.dirtyRev or null;
  system.stateVersion = 6;

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "claude-code"
      "discord"
    ];

  system.defaults.NSGlobalDomain.ApplePressAndHoldEnabled = false;

  # Safari preferences removed — macOS sandboxes Safari's plist,
  # so `defaults write` fails and blocks activation.
  # Configure Safari preferences manually in the app instead.
  system.defaults.CustomUserPreferences = { };

  programs.zsh.enable = true;
}
