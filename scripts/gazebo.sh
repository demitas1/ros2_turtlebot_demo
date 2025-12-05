#!/bin/bash
# =============================================================================
# Gazeboのみ起動スクリプト
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_DIR/turtlebot3_docker"

cd "$DOCKER_DIR"

# 使用方法を表示
usage() {
    echo "使用方法: $0 [オプション]"
    echo ""
    echo "オプション:"
    echo "  -d, --detach  バックグラウンドで起動"
    echo "  -h, --help    このヘルプを表示"
}

# 引数解析
DETACH=false

while [[ $# -gt 0 ]]; do
    case $1 in
        -d|--detach)
            DETACH=true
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

# X11アクセス許可
echo "X11アクセスを許可しています..."
xhost +local:docker > /dev/null 2>&1

echo ""
echo "=========================================="
echo "  Gazebo シミュレータ起動"
echo "=========================================="
echo ""
echo "起動サービス:"
echo "  - Gazebo (シミュレータのみ)"
echo ""
echo "別ターミナルで実行:"
echo "  ./scripts/rviz.sh      # RViz2起動"
echo "  ./scripts/teleop.sh    # キーボード操作"
echo "  ./scripts/shell.sh     # ROS2シェル"
echo ""
if [ "$DETACH" = true ]; then
    echo "モード: バックグラウンド"
    echo "終了: ./scripts/stop.sh"
else
    echo "終了: Ctrl+C または ./scripts/stop.sh"
fi
echo "=========================================="
echo ""

if [ "$DETACH" = true ]; then
    docker compose up -d gazebo
    echo "Gazeboをバックグラウンドで起動しました。"
    echo "ログ確認: docker compose logs -f gazebo"
else
    docker compose up gazebo
fi
