{ pkgs, ... }:
{
  imports = [ ./macos-defaults.nix ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  # https://nix-darwin.github.io/nix-darwin/manual/#opt-system.stateVersion
  system.stateVersion = 6;
  system.primaryUser = "suzukishinnosuke";

  # NOTE: Nixはnix-installerで入れたので、nix-darwinでは管理しない
  nix.enable = false;

  programs.fish.enable = true;
  # chshでログインシェルにできるよう/etc/shellsに登録
  environment.shells = [ pkgs.fish ];

  # sudoをTouch IDで認証する
  security.pam.services.sudo_local.touchIdAuth = true;

  homebrew = {
    enable = true;
    # 一覧にないものは消さない
    onActivation.cleanup = "none";

    brews = [ "composer" ];

    casks = [
      "docker-desktop"
      "font-jetbrains-mono-nerd-font"
      "ghostty"
      "libreoffice"
      "1password"
      "1password-cli"
      "google-chrome"
      "slack"
      "notion"
      "discord"
      "visual-studio-code"
      "phpstorm"
      "tableplus"
      "postman"
      "mysqlworkbench"
      "pgadmin4"
      "cyberduck"
      "raycast"
      "claude"
      "karabiner-elements"
      "zoom"
      "logi-options+"
      "alt-tab"
      "runcat-neo"
      "google-japanese-ime"
      # NOTE: "orca" だけだとPlotlyの別アプリになる
      "stablyai/orca/orca"
    ];
  };
}
