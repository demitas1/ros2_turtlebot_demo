#!/bin/bash
# =============================================================================
# Navigation2（自律移動）起動スクリプト
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

# マップ名を引数から取得
MAP_NAME="${1:-my_map}"
MAP_FILE="/maps/${MAP_NAME}.yaml"

echo "=========================================="
echo "  Navigation2（自律移動）"
echo "=========================================="
echo ""
echo "使用マップ: $MAP_FILE"
echo ""
echo "RViz2での操作:"
echo "  1. '2D Pose Estimate'で初期位置を設定"
echo "  2. '2D Goal Pose'で目標位置を設定"
echo ""
echo "終了: Ctrl+C"
echo "=========================================="
echo ""

# Navigation2起動
docker compose exec ros2_nodes bash -c "
    source /opt/ros/jazzy/setup.bash && \
    source /ros2_ws/install/setup.bash && \
    ros2 launch turtlebot3_navigation2 navigation2.launch.py \
        map:=${MAP_FILE} \
        use_sim_time:=true
"
