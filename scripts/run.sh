#!/usr/bin/env bash
# run:setup — 冪等 (idempotent) 的前置作業，不啟動任何服務。
# 啟動是 `npm run dev`，建置是 `npm run build`。
set -euo pipefail
cd "$(dirname "$0")/.."

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/gameboy-rpg"
mkdir -p "$CONFIG_DIR/data" "$CONFIG_DIR/logs" tmp

# 首次執行時放一份設定範例 (不覆蓋既有設定)
if [ ! -f "$CONFIG_DIR/gameboy-rpg.yaml" ] && [ -f config/example/gameboy-rpg.yaml ]; then
  cp config/example/gameboy-rpg.yaml "$CONFIG_DIR/gameboy-rpg.yaml"
  echo "seeded $CONFIG_DIR/gameboy-rpg.yaml"
fi

ln -sfn "$CONFIG_DIR" tmp/config

echo "setup 完成；啟動用 npm run dev"
