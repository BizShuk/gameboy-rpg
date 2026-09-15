#!/usr/bin/env bash
# pm2 task `gameboy-rpg` 的進入點：建置後以前景執行 server。
# 前置作業 (設定目錄與範例設定) 由 scripts/run.sh 負責，這支不建立任何東西。
set -euo pipefail
cd "$(dirname "$0")/.."

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/gameboy-rpg"

go build -o "$CONFIG_DIR/gameboy-rpg" ./cmd/gameboy-rpg
exec "$CONFIG_DIR/gameboy-rpg" "$@"
