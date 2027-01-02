{ pkgs, ... }:
let
  # Git関連ツール
  gitTools = with pkgs; [
    git
    gh
    lazygit
    delta
    git-lfs
  ];

  # CLI/TUI系
  cliTools = with pkgs; [
    yazi
    fd
    jq
    poppler-utils
    bat
    eza
    ripgrep
    fzf
  ];

  # シェル関連
  shellTools = with pkgs; [
    fish
    direnv
    mise
    zoxide
    starship
  ];

  # 開発ツール
  devTools = with pkgs; [
    ctop
    awscli2
    go
    tenv
    nixfmt
  ];
in
{
  home.username = "suzukishinnosuke";
  home.homeDirectory = "/Users/suzukishinnosuke";
  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;

  home.packages = gitTools ++ cliTools ++ shellTools ++ devTools;
}
