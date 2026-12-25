#!/bin/bash
# 一键同步：把 ~/Documents/网页 的修改推送到 GitHub Pages，并覆盖更新 4 个豆包 Link。
# 用法：./sync.sh "提交说明"（不带说明时使用默认文案）
set -euo pipefail
cd "$(dirname "$0")"

MSG="${1:-chore: sync site}"
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "$MSG"
fi
git push origin main

json_get() {
  python3 -c 'import sys,json
try:
    d=json.load(sys.stdin)
except Exception:
    print(""); sys.exit(0)
data=d.get("data") or {}
print(data.get(sys.argv[1], "") or "")' "$1"
}

deploy_and_wait() {
  local file="$1" app="$2" out release_id online status
  out="$(lark-cli apps +deploy --file-path "./$file" --app-id "$app")"
  online="$(printf '%s' "$out" | json_get online_url)"
  if [ -n "$online" ]; then
    echo "✓ ${file} 已上线（${app}）"
    return 0
  fi
  release_id="$(printf '%s' "$out" | json_get release_id)"
  if [ -z "$release_id" ]; then
    echo "✗ $file 发布失败：" >&2
    printf '%s\n' "$out" >&2
    return 1
  fi
  echo "→ ${file} 已提交发布（${app} / ${release_id}），等待完成…"
  for _ in $(seq 1 100); do
    sleep 3
    out="$(lark-cli apps +release-get --app-id "$app" --release-id "$release_id")"
    status="$(printf '%s' "$out" | json_get status)"
    case "$status" in
      finished)
        echo "✓ ${file} 已上线（${app}）"
        return 0
        ;;
      failed|error|cancelled)
        echo "✗ $file 发布失败：" >&2
        printf '%s\n' "$out" >&2
        return 1
        ;;
    esac
  done
  echo "✗ ${file} 等待发布超时，稍后用 lark-cli apps +release-get 复查" >&2
  return 1
}

deploy_and_wait "index.html" "app_17mm952kne2"
deploy_and_wait "skills.html" "app_17mngqksgrc"
deploy_and_wait "local-chat.html" "app_17mn5ahr9pg"
deploy_and_wait "resume/index.html" "app_17mma9jx1u8"

echo "全部同步完成：GitHub Pages 与 4 个豆包 Link 均为最新版本"