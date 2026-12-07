#!/bin/bash

DOTFILES_DIR="$HOME/dotfiles"

cd "$DOTFILES_DIR" || exit 1

echo "シンボリックリンクを設定します 📝"

# Gitで管理している隠しファイルだけを対象にする（.gitignoreと.github/は除外）
git ls-files -z | grep -zE '^\.' | grep -zvE '^\.(gitignore|github/)' |
while IFS= read -r -d '' f; do
  mkdir -p "$HOME/$(dirname "$f")"
  ln -sfv "$DOTFILES_DIR/$f" "$HOME/$f"
done

echo "シンボリックリンクの設定が完了しました ✅"
