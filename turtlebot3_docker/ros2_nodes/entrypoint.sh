#!/bin/bash
set -e

# ROS2 環境読み込み
source /opt/ros/${ROS_DISTRO}/setup.bash
source /ros2_ws/install/setup.bash

# 環境変数設定
export TURTLEBOT3_MODEL=${TURTLEBOT3_MODEL:-burger}
export ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-30}
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

# コマンド実行
exec "$@"
