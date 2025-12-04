#!/bin/bash
# =============================================================================
# TurtleBot3 シミュレーション終了スクリプト
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

echo "=========================================="
echo "  TurtleBot3 シミュレーション終了"
echo "=========================================="
echo ""

# 全コンテナ停止
echo "コンテナを停止しています..."
docker compose --profile teleop --profile slam down

echo ""
echo "全コンテナが停止しました。"
