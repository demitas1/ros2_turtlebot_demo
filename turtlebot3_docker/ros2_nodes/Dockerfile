# =============================================================================
# ROS2 Jazzy ノードコンテナ（ヘッドレス）
# Nav2, SLAM, Teleop 等の制御ノード用
# =============================================================================
FROM ros:jazzy-ros-base

# 環境変数
ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=jazzy
ENV TURTLEBOT3_MODEL=burger
ENV ROS_DOMAIN_ID=30

# =============================================================================
# ROS2 パッケージ インストール
# =============================================================================
RUN apt-get update && apt-get install -y \
    # TurtleBot3 基本パッケージ
    ros-${ROS_DISTRO}-turtlebot3-msgs \
    ros-${ROS_DISTRO}-turtlebot3-node \
    ros-${ROS_DISTRO}-turtlebot3-teleop \
    ros-${ROS_DISTRO}-turtlebot3-bringup \
    ros-${ROS_DISTRO}-dynamixel-sdk \
    # Navigation2
    ros-${ROS_DISTRO}-navigation2 \
    ros-${ROS_DISTRO}-nav2-bringup \
    # SLAM
    ros-${ROS_DISTRO}-slam-toolbox \
    ros-${ROS_DISTRO}-cartographer-ros \
    # Teleop
    ros-${ROS_DISTRO}-teleop-twist-keyboard \
    ros-${ROS_DISTRO}-teleop-twist-joy \
    # DDS（CycloneDDS推奨）
    ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
    # ツール
    ros-${ROS_DISTRO}-tf2-tools \
    ros-${ROS_DISTRO}-tf-transformations \
    python3-colcon-common-extensions \
    git \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# TurtleBot3 Navigation パラメータ（ソースから取得）
# =============================================================================
WORKDIR /ros2_ws/src
RUN git clone -b jazzy https://github.com/ROBOTIS-GIT/turtlebot3.git

WORKDIR /ros2_ws
RUN /bin/bash -c "source /opt/ros/${ROS_DISTRO}/setup.bash && \
    colcon build --symlink-install --packages-select turtlebot3_navigation2"

# =============================================================================
# 環境設定
# =============================================================================
RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /root/.bashrc && \
    echo "source /ros2_ws/install/setup.bash" >> /root/.bashrc && \
    echo "export TURTLEBOT3_MODEL=${TURTLEBOT3_MODEL}" >> /root/.bashrc && \
    echo "export ROS_DOMAIN_ID=${ROS_DOMAIN_ID}" >> /root/.bashrc && \
    echo "export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp" >> /root/.bashrc

# =============================================================================
# エントリーポイント
# =============================================================================
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
