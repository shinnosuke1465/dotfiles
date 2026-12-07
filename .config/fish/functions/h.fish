# fzfで履歴を検索して、選んだコマンドを次のプロンプトにセットする
function h --description 'fzfで履歴を選んで、次のプロンプトに入れる'
    set -l cmd (history --null | fzf --read0 --no-sort --height 40% --reverse --query "$argv" | string collect)
    test -n "$cmd"; or return
    set -g __h_cmd $cmd
    # 関数内からはコマンドラインを書き換えられないので、hの終了直後に書き込む
    function __h_put --on-event fish_postexec
        commandline -r -- $__h_cmd
        set -e __h_cmd
        functions -e __h_put
    end
end
