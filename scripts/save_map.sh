#!/bin/bash
# =============================================================================
# マップ保存スクリプト
# SLAM実行後に使用してください
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

# マップ名を引数から取得
MAP_NAME="${1:-my_map}"

echo "=========================================="
echo "  マップ保存"
echo "=========================================="
echo ""
echo "マップ名: $MAP_NAME"
echo "保存先: turtlebot3_docker/maps/${MAP_NAME}.yaml, turtlebot3_docker/maps/${MAP_NAME}.pgm"
echo ""

# マップ保存コマンド実行
docker compose exec ros2_nodes bash -c "
    source /opt/ros/jazzy/setup.bash && \
    ros2 run nav2_map_server map_saver_cli -f /maps/${MAP_NAME}
"

if [ $? -eq 0 ]; then
    echo ""
    echo "マップを保存しました。"
    echo ""
    echo "Navigation2での使用:"
    echo "  ./scripts/nav2.sh ${MAP_NAME}"
else
    echo ""
    echo "エラー: マップの保存に失敗しました。"
    echo "SLAMが実行中か確認してください。"
fi
