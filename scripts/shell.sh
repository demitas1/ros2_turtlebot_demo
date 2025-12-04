#!/bin/bash
# =============================================================================
# ROS2ノードコンテナへのシェルアクセス
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

echo "=========================================="
echo "  ROS2ノードコンテナ シェル"
echo "=========================================="
echo ""
echo "利用可能なコマンド例:"
echo "  ros2 topic list"
echo "  ros2 topic echo /scan"
echo "  ros2 run turtlebot3_teleop teleop_keyboard"
echo "  ros2 launch slam_toolbox online_async_launch.py"
echo ""
echo "終了: exit"
echo "=========================================="
echo ""

docker compose exec ros2_nodes bash
