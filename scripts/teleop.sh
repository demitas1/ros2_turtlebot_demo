#!/bin/bash
# =============================================================================
# Teleop（キーボード操作）起動スクリプト
# 別ターミナルで実行してください
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

echo "=========================================="
echo "  Teleop（キーボード操作）"
echo "=========================================="
echo ""
echo "操作方法:"
echo "  W: 前進  X: 後退"
echo "  A: 左回転  D: 右回転"
echo "  S: 停止"
echo "  Q/Z: 速度増減"
echo "  E/C: 回転速度増減"
echo ""
echo "終了: Ctrl+C"
echo "=========================================="
echo ""

# docker compose runでインタラクティブモードで起動
# --rm: 終了後にコンテナを削除
# --no-deps: 依存サービス（gazebo）を再作成しない
# --name: コンテナ名を固定
docker compose run --rm --no-deps --name tb3_teleop teleop
