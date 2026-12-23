{ lib, ... }:
{
  imports = [
    ./awscli
    ./claude.nix
    ./fish.nix
    ./fzf.nix
    ./git.nix
    ./home.nix
    ./neovim.nix
    ./shell.nix
    ./shell-generic.nix
    ./sops.nix
    ./starship.nix
    ./tmux
    # ./opencode.nix
    (
      { ... }:
      {
        home.shell.enableFishIntegration = true;
      }
    )
  ];

  programs.home-manager.enable = true;
}
