#!/usr/bin/env bash
# 用法：GITHUB_TOKEN=xxx REPO=你的用户名/仓库名 bash push.sh
set -euo pipefail
: "${REPO:?请先设置 REPO=你的GitHub用户名/仓库名}"
: "${GITHUB_TOKEN:?请先设置 GITHUB_TOKEN（repo 权限的 personal access token）}"
cd "$(dirname "$0")"
git init -q 2>/dev/null || true
git add -A
git -c user.name="${GIT_NAME:-demo}" -c user.email="${GIT_EMAIL:-demo@local}" commit -qm "待处理页任务卡版 Demo" || true
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://x-access-token:${GITHUB_TOKEN}@github.com/${REPO}.git"
git push -uf origin main
echo "已推送到 https://github.com/${REPO}"
