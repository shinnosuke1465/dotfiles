#########################################
# 環境変数
#########################################

# nixのPATH（Homebrewより優先）
fish_add_path ~/.nix-profile/bin /nix/var/nix/profiles/default/bin
# brew・Claude CodeのPATH
fish_add_path --append /opt/homebrew/bin ~/.local/bin
# nix-darwinのPATH
fish_add_path --append /run/current-system/sw/bin

#########################################
# ツールごとの設定
#########################################

# mise
mise activate fish | source
# direnv
# https://github.com/direnv/direnv/blob/master/docs/hook.md#fish
direnv hook fish | source
# zoxide
zoxide init fish | source
# starship
starship init fish | source
