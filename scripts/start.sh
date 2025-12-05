#!/bin/bash
# =============================================================================
# TurtleBot3 シミュレーション起動スクリプト
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

# X11アクセス許可
echo "X11アクセスを許可しています..."
xhost +local:docker > /dev/null 2>&1

# 使用方法を表示
usage() {
    echo "使用方法: $0 [オプション]"
    echo ""
    echo "オプション:"
    echo "  --teleop    Teleop（キーボード操作）も起動"
    echo "  --slam      SLAM（地図作成）も起動"
    echo "  --all       全サービスを起動"
    echo "  --build     起動前にビルドを実行"
    echo "  -h, --help  このヘルプを表示"
    echo ""
    echo "例:"
    echo "  $0              # 基本起動（Gazebo + RViz + ROS2ノード）"
    echo "  $0 --teleop     # 基本 + Teleop"
    echo "  $0 --slam       # 基本 + SLAM"
    echo "  $0 --all        # 全サービス起動"
}

# 引数解析
TELEOP=false
SLAM=false
BUILD=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --teleop)
            TELEOP=true
            shift
            ;;
        --slam)
            SLAM=true
            shift
            ;;
        --all)
            TELEOP=true
            SLAM=true
            shift
            ;;
        --build)
            BUILD=true
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "不明なオプション: $1"
            usage
            exit 1
            ;;
    esac
done

# ビルド実行
if [ "$BUILD" = true ]; then
    echo "コンテナをビルドしています..."
    docker compose build
fi

# プロファイル構築
PROFILES=""
if [ "$TELEOP" = true ]; then
    PROFILES="$PROFILES --profile teleop"
fi
if [ "$SLAM" = true ]; then
    PROFILES="$PROFILES --profile slam"
fi

# 起動
echo ""
echo "=========================================="
echo "  TurtleBot3 シミュレーション起動"
echo "=========================================="
echo ""
echo "起動サービス:"
echo "  - Gazebo (シミュレータ)"
echo "  - ROS2 Nodes (制御ノード)"
if [ "$TELEOP" = true ]; then
    echo "  - Teleop (キーボード操作)"
fi
if [ "$SLAM" = true ]; then
    echo "  - SLAM (地図作成)"
fi
echo ""
echo "別ターミナルで実行:"
echo "  ./scripts/rviz.sh      # RViz2起動"
echo "  ./scripts/teleop.sh    # キーボード操作"
echo ""
echo "終了: Ctrl+C または ./scripts/stop.sh"
echo "=========================================="
echo ""

# docker compose up実行
if [ -n "$PROFILES" ]; then
    docker compose $PROFILES up gazebo ros2_nodes
else
    docker compose up gazebo ros2_nodes
fi
