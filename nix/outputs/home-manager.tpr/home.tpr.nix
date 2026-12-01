{
  outputs,
  pkgs,
  ...
}: {
  # home-manager switch --flake .#hm-tpr --extra-experimental-features 'nix-command' --extra-experimental-features 'flakes'
  # source ~/.profile.backup
  imports = [
    outputs.homeModules.dev-programs
  ];

  home.sessionVariables = {
    DOTS_BRANCH_NAME = "hm-tpr";
  };

  home.packages = with pkgs; [
    (writeShellScriptBin "dots:rebuild" ''
      home-manager switch --flake .#hm-tpr --extra-experimental-features 'nix-command' --extra-experimental-features 'flakes'
    '')
  ];

  home.file.extra-profile = {
    source = ./profile;
    target = ".extra-profile";
  };
  programs.bash.profileExtra = ''
    source ~/.extra-profile
    export DOTS_BRANCH_NAME="hm-tpr"
  '';

  nixpkgs.config.allowUnfree = true;

  home.username = "nicklundin";
  home.homeDirectory = "/home/nicklundin";

  home.stateVersion = "26.05"; # Please read the comment before changing.

  programs.home-manager.enable = true;
}
