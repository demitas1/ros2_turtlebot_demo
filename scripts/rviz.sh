#!/bin/bash
# =============================================================================
# RViz2（可視化）起動スクリプト
# Gazebo起動後に別ターミナルで実行してください
# =============================================================================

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

echo ""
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
if [ "$DETACH" = true ]; then
    echo "モード: バックグラウンド"
    echo "終了: ./scripts/stop.sh"
else
    echo "終了: Ctrl+C またはRViz2ウィンドウを閉じる"
fi
echo "=========================================="
echo ""

# docker compose upでRVizを起動
# --no-deps: 依存サービス（gazebo）を再作成しない
if [ "$DETACH" = true ]; then
    docker compose up -d --no-deps rviz
    echo "RViz2をバックグラウンドで起動しました。"
    echo "ログ確認: docker compose logs -f rviz"
else
    docker compose up --no-deps rviz
fi
