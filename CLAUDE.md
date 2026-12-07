# CLAUDE.md

このファイルは、AIエージェントがこのリポジトリで作業する際のガイダンスを提供します。

## ディレクトリ設計

```
.
├── .claude                         # Claude Codeの設定（~/.claude にファイル単位でリンク）
│   ├── CLAUDE.md                   # 全プロジェクト共通の指示
│   ├── settings.json               # 権限・hooks・ステータスライン
│   └── statusline.sh               # ステータスラインのスクリプト
├── .config                         # 各種ツールの設定
│   ├── fish
│   │   ├── config.fish             # PATH・mise・direnv
│   │   ├── conf.d/abbr.fish        # abbr
│   │   └── functions/y.fish        # yaziのラッパー
│   ├── ghostty/config              # Ghostty（fishを起動）
│   ├── mise/config.toml            # 言語の版・npm製CLI
│   └── nix
│       ├── home-manager/home.nix   # CLIツール
│       └── nix-darwin
│           ├── default.nix         # GUIアプリ（Homebrew cask）・fish・Touch ID
│           └── macos-defaults.nix  # macOSの設定
├── .gitconfig                      # Git（名前・メールは ~/.gitconfig.local）
├── .gitignore
├── CLAUDE.md
├── cspell.json                     # cspellの設定
├── flake.lock
├── flake.nix                       # Home Manager・nix-darwinの入口
└── setup.sh                        # Git管理の . で始まるファイルをホームにリンク
```

## 共通的なルール

- コミット・プッシュは基本的に `main` ブランチに対して行う
- コミットメッセージは英語で記述する
- ファイル編集時は不要な空白を削除し、ファイル末尾には必ず改行を入れる
- 秘密情報（トークン・鍵・個人のメールアドレス）はコミットしない。名前とメールは `~/.gitconfig.local` に書く
- 新しいファイルは `git add` してから反映する（Flakes は Git 管理のファイルしか読まない）
- cspell の警告が出た単語は、正しい綴りの固有名詞・コマンド名なら `cspell.json` の `words` に追加する（綴りの間違いなら直す）

## 反映のコマンド

```bash
home-manager switch --flake ~/dotfiles         # home.nix
sudo darwin-rebuild switch --flake ~/dotfiles  # default.nix・macos-defaults.nix
bash setup.sh                                  # 新しい設定ファイルをホームにリンク
```
