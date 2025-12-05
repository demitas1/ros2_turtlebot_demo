#!/bin/bash
# =============================================================================
# RViz2（可視化）起動スクリプト
# Gazebo起動後に別ターミナルで実行してください
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

echo "=========================================="
echo "  RViz2（可視化）"
echo "=========================================="
echo ""
echo "使用方法:"
echo "  - トピックを追加してロボットの状態を可視化"
echo "  - /scan: LiDARデータ"
echo "  - /map: SLAMマップ"
echo "  - TF: 座標フレーム"
echo ""
echo "終了: Ctrl+C またはRViz2ウィンドウを閉じる"
echo "=========================================="
echo ""

# docker compose upでRVizを起動
# --no-deps: 依存サービス（gazebo）を再作成しない
docker compose up --no-deps rviz
