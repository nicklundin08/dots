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
    keychain
    awscli2
    cursor-cli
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
  programs.bash.bashrcExtra = ''
    if [ -z "$TMUX" ]; then
        ${pkgs.keychain} -q ~/.ssh/tpr
        ${pkgs.keychain} -q ~/.ssh/id_ed25519
    fi
    . ~/.keychain/$(hostname)-sh 2>/dev/null
  '';

  programs.git.settings = {
    user.email = "nick.lundin@review.com";
    user.name = "Nick Lundin";
    extraConfig.github.user = "nicklundinreview";
  };

  nixpkgs.config.allowUnfree = true;

  home.username = "nicklundin";
  home.homeDirectory = "/home/nicklundin";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
