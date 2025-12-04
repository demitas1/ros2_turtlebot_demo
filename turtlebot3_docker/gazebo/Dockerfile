# =============================================================================
# Gazebo Harmonic + ROS2 Jazzy コンテナ
# TurtleBot3 シミュレーション用
# =============================================================================
FROM osrf/ros:jazzy-desktop

# 環境変数
ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=jazzy
ENV TURTLEBOT3_MODEL=burger
ENV ROS_DOMAIN_ID=30

# =============================================================================
# Gazebo Harmonic インストール
# =============================================================================
RUN apt-get update && apt-get install -y \
    wget \
    lsb-release \
    gnupg \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Gazebo リポジトリ追加
RUN wget https://packages.osrfoundation.org/gazebo.gpg \
    -O /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] \
    http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" \
    | tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null

# Gazebo Harmonic + ROS-GZ ブリッジ インストール
RUN apt-get update && apt-get install -y \
    gz-harmonic \
    ros-${ROS_DISTRO}-ros-gz \
    ros-${ROS_DISTRO}-ros-gz-bridge \
    ros-${ROS_DISTRO}-ros-gz-sim \
    ros-${ROS_DISTRO}-ros-gz-image \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# TurtleBot3 パッケージ インストール
# =============================================================================
RUN apt-get update && apt-get install -y \
    ros-${ROS_DISTRO}-turtlebot3* \
    ros-${ROS_DISTRO}-dynamixel-sdk \
    ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
    python3-colcon-common-extensions \
    git \
    && rm -rf /var/lib/apt/lists/*

# TurtleBot3 シミュレーション（ソースからビルド - 最新版対応）
WORKDIR /ros2_ws/src
RUN git clone -b jazzy https://github.com/ROBOTIS-GIT/turtlebot3_simulations.git

WORKDIR /ros2_ws
RUN /bin/bash -c "source /opt/ros/${ROS_DISTRO}/setup.bash && \
    colcon build --symlink-install"

# =============================================================================
# 環境設定
# =============================================================================
RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /root/.bashrc && \
    echo "source /ros2_ws/install/setup.bash" >> /root/.bashrc && \
    echo "export TURTLEBOT3_MODEL=${TURTLEBOT3_MODEL}" >> /root/.bashrc && \
    echo "export ROS_DOMAIN_ID=${ROS_DOMAIN_ID}" >> /root/.bashrc && \
    echo "export GZ_SIM_RESOURCE_PATH=/ros2_ws/src/turtlebot3_simulations/turtlebot3_gazebo/models" >> /root/.bashrc

# =============================================================================
# エントリーポイント
# =============================================================================
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
