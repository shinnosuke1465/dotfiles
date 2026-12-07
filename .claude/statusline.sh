#!/bin/bash
# Claude Code ステータスライン（インライン・1行・バー付き）
# サブスクのレート制限使用量（5時間 / 7日）と、コンテキストウィンドウ使用量を
# 塗りつぶしバー＋％＋リセット残り時間で表示する。

input=$(cat)

# ---- フィールド抽出 ----
MODEL=$(echo "$input" | jq -r '.model.display_name // "?"')

# コンテキストウィンドウ
CTX_PCT=$(echo "$input"   | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
CTX_SIZE=$(echo "$input"  | jq -r '.context_window.context_window_size // 200000')
CTX_IN=$(echo "$input"    | jq -r '.context_window.total_input_tokens // 0')
CTX_OUT=$(echo "$input"   | jq -r '.context_window.total_output_tokens // 0')

# サブスクのレート制限（Pro/Max のみ・最初のAPI応答後に存在）
FIVE_H_PCT=$(echo "$input"   | jq -r '.rate_limits.five_hour.used_percentage // empty')
FIVE_H_RESET=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
WEEK_PCT=$(echo "$input"     | jq -r '.rate_limits.seven_day.used_percentage // empty')
WEEK_RESET=$(echo "$input"   | jq -r '.rate_limits.seven_day.resets_at // empty')

# ---- 色 ----
GREEN='\033[32m'; YELLOW='\033[33m'; RED='\033[31m'; OLIVE='\033[38;5;100m'
DIM='\033[2m'; RESET='\033[0m'

# 使用率に応じてバー色を返す（0-100 の整数）
pct_color() {
  local p=$1
  if   [ "$p" -ge 90 ]; then printf '%b' "$RED"
  elif [ "$p" -ge 70 ]; then printf '%b' "$YELLOW"
  else printf '%b' "$OLIVE"; fi
}

# 8文字の塗りつぶしバー（0-100 の整数）
make_bar() {
  local p=$1 w=8
  [ "$p" -gt 100 ] && p=100; [ "$p" -lt 0 ] && p=0
  local filled=$((p * w / 100))
  local empty=$((w - filled))
  local fill="" pad=""
  [ "$filled" -gt 0 ] && printf -v fill "%${filled}s" && fill="${fill// /█}"
  [ "$empty"  -gt 0 ] && printf -v pad  "%${empty}s"  && pad="${pad// /░}"
  printf '%s' "${fill}${pad}"
}

# Unixエポック秒 -> 「Xh Ym」形式
time_until() {
  local target=$1 now diff h m
  now=$(date +%s); diff=$((target - now))
  [ "$diff" -lt 0 ] && diff=0
  h=$((diff / 3600)); m=$(((diff % 3600) / 60))
  if [ "$h" -gt 0 ]; then printf '%dh%dm' "$h" "$m"; else printf '%dm' "$m"; fi
}

# トークン数 -> k 表記（例: 197300 -> 197.3k）
to_k() {
  awk -v n="$1" 'BEGIN { printf "%.1fk", n/1000 }'
}

# レート制限1セグメント「ラベル: ███░░░░░ NN%(reset: Xh Ym)」
render_limit() {
  local label=$1 pct=$2 reset=$3
  local p color bar reset_txt
  p=$(printf '%.0f' "$pct")
  color=$(pct_color "$p"); bar=$(make_bar "$p")
  reset_txt=""
  [ -n "$reset" ] && reset_txt="${DIM}(reset: $(time_until "$reset"))${RESET}"
  printf '%b%s:%b %b%s%b %s%%%s' \
    "$DIM" "$label" "$RESET" \
    "$color" "$bar" "$RESET" \
    "$p" "$reset_txt"
}

# ---- 組み立て ----
OUT="${DIM}[$MODEL]${RESET}"

# Rate Limits
if [ -n "$FIVE_H_PCT" ] || [ -n "$WEEK_PCT" ]; then
  OUT="${OUT}  ${DIM}Rate Limits:${RESET}"
  [ -n "$FIVE_H_PCT" ] && OUT="${OUT}  $(render_limit '5h' "$FIVE_H_PCT" "$FIVE_H_RESET")"
  [ -n "$WEEK_PCT" ]   && OUT="${OUT}  $(render_limit '7d' "$WEEK_PCT" "$WEEK_RESET")"
else
  OUT="${OUT}  ${DIM}Rate Limits: 取得待ち…${RESET}"
fi

# Ctx（使用率バー + 絶対トークン数）
c=$(pct_color "$CTX_PCT"); ctx_bar=$(make_bar "$CTX_PCT")
CTX_USED=$((CTX_IN + CTX_OUT))
OUT="${OUT}  ${DIM}|${RESET}  ${DIM}Ctx:${RESET} ${c}${ctx_bar}${RESET} ${CTX_PCT}% ${DIM}($(to_k "$CTX_USED")/$(to_k "$CTX_SIZE"))${RESET}"

printf '%b\n' "$OUT"
