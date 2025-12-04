#!/bin/bash
# =============================================================================
# SLAM（地図作成）起動スクリプト
# 別ターミナルで実行してください
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

echo "=========================================="
echo "  SLAM（地図作成）"
echo "=========================================="
echo ""
echo "使用方法:"
echo "  1. Teleopでロボットを走行させて環境を探索"
echo "  2. RViz2で/mapトピックを追加して地図を確認"
echo "  3. 地図保存: ./scripts/save_map.sh <マップ名>"
echo ""
echo "終了: Ctrl+C"
echo "=========================================="
echo ""

# --no-depsで依存サービス（gazebo）を再作成しない
docker compose --profile slam up --no-deps slam
