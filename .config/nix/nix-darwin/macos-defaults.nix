# Macの設定（Dock・Finderなど）
# https://nix-darwin.github.io/nix-darwin/manual/
{ ... }:
{
  system.defaults = {
    NSGlobalDomain = {
      # キーリピートの速さ（設定画面の最速は2）
      KeyRepeat = 1;
      # キーリピートが始まるまで（設定画面の最短は15）
      InitialKeyRepeat = 10;
      # 英単語の自動修正
      NSAutomaticSpellingCorrectionEnabled = false;
      # 文頭の自動大文字
      NSAutomaticCapitalizationEnabled = false;
      # 引用符の自動変換
      NSAutomaticQuoteSubstitutionEnabled = false;
      # ダッシュの自動変換
      NSAutomaticDashSubstitutionEnabled = false;
      # スペース2回でピリオド
      NSAutomaticPeriodSubstitutionEnabled = false;
      # トラックパッドの速さ（カーソルの速さ）
      "com.apple.trackpad.scaling" = 3.0;
      # スクロールの方向（ナチュラル）
      "com.apple.swipescrolldirection" = true;
      # 拡張子を全部表示
      AppleShowAllExtensions = true;
      # ダークモード
      AppleInterfaceStyle = "Dark";
      # 24時間表示
      AppleICUForce24HourTime = true;
      # サイドバーのアイコンの大きさ
      NSTableViewDefaultSizeMode = 2;
      # メニューバーの項目の間隔
      NSStatusItemSpacing = 2;
    };
    hitoolbox = {
      # fn キー（地球儀）の動作
      AppleFnUsageType = "Show Emoji & Symbols";
    };
    trackpad = {
      # タップでクリック
      Clicking = false;
      # 3本指でドラッグ
      TrackpadThreeFingerDrag = true;
      # クリックの強さ
      FirstClickThreshold = 0;
    };
    dock = {
      # Dock を自動で隠す
      autohide = true;
      # Dock の大きさ
      tilesize = 34;
      # Dock の位置
      orientation = "bottom";
      # 最近使ったアプリを出す
      show-recents = false;
      # デスクトップの並び替え
      mru-spaces = false;
      # ホットコーナー（右下）
      wvous-br-corner = 1;
    };
    finder = {
      # 隠しファイルを表示
      AppleShowAllFiles = true;
      # パスバー
      ShowPathbar = true;
      # ステータスバー
      ShowStatusBar = true;
      # 表示形式
      FXPreferredViewStyle = "Nlsv";
      # 拡張子の変更の確認
      FXEnableExtensionChangeWarning = false;
      # 検索の範囲
      FXDefaultSearchScope = "SCcf";
    };
    menuExtraClock = {
      # 時計に曜日を出す
      ShowDayOfWeek = true;
    };
    controlcenter = {
      # 電池の％
      BatteryShowPercentage = true;
    };
    WindowManager = {
      # 壁紙クリックでデスクトップ表示
      EnableStandardClickToShowDesktop = false;
    };
    screencapture = {
      # 保存先（フォルダは先に作っておく必要がある）
      # https://github.com/nix-darwin/nix-darwin/issues/1240
      location = "~/Pictures/Screenshots";
    };
    CustomUserPreferences = {
      # ネットワーク先に .DS_Store を作らない
      "com.apple.desktopservices".DSDontWriteNetworkStores = true;
    };
  };
}
