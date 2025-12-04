# =============================================================================
# RViz2 可視化コンテナ
# ROS2 Jazzy
# =============================================================================
FROM osrf/ros:jazzy-desktop

# 環境変数
ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=jazzy
ENV TURTLEBOT3_MODEL=burger
ENV ROS_DOMAIN_ID=30

# =============================================================================
# ROS2 パッケージ インストール
# =============================================================================
RUN apt-get update && apt-get install -y \
    # RViz2
    ros-${ROS_DISTRO}-rviz2 \
    ros-${ROS_DISTRO}-rviz-common \
    ros-${ROS_DISTRO}-rviz-default-plugins \
    # TurtleBot3 モデル表示用
    ros-${ROS_DISTRO}-turtlebot3-description \
    ros-${ROS_DISTRO}-turtlebot3-msgs \
    # Nav2 可視化
    ros-${ROS_DISTRO}-nav2-rviz-plugins \
    # DDS
    ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
    # ツール
    ros-${ROS_DISTRO}-tf2-tools \
    python3-colcon-common-extensions \
    git \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# RViz設定ファイル用ディレクトリ
# =============================================================================
RUN mkdir -p /root/.rviz2

# =============================================================================
# 環境設定
# =============================================================================
RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /root/.bashrc && \
    echo "export TURTLEBOT3_MODEL=${TURTLEBOT3_MODEL}" >> /root/.bashrc && \
    echo "export ROS_DOMAIN_ID=${ROS_DOMAIN_ID}" >> /root/.bashrc && \
    echo "export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp" >> /root/.bashrc

# =============================================================================
# エントリーポイント
# =============================================================================
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["rviz2"]
