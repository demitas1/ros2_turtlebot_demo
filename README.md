# TurtleBot3 Docker環境 (ROS2 Jazzy + Gazebo Harmonic)

実機なしでROS2を学習するためのTurtleBot3シミュレーション環境です。

## 構成

```
┌─────────────────────────────────────────────────────────────────┐
│                      Ubuntu 24.04 Host                          │
│                                                                 │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │   Gazebo    │  │  ROS2 Node  │  │   RViz2     │             │
│  │  Harmonic   │  │ (Headless)  │  │             │             │
│  │             │  │             │  │             │             │
│  │ - Simulator │  │ - teleop    │  │ - 可視化    │             │
│  │ - ros_gz    │  │ - nav2      │  │             │             │
│  │             │  │ - slam      │  │             │             │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘             │
│         │                │                │                     │
│         └────────────────┴────────────────┘                     │
│                     DDS (host network)                          │
│                                                                 │
│         │                                 │                     │
│         ▼                                 ▼                     │
│  ┌──────────────────────────────────────────────────┐          │
│  │                 X11 Display                       │          │
│  └──────────────────────────────────────────────────┘          │
└─────────────────────────────────────────────────────────────────┘
```

## 前提条件

### ホスト環境
- Ubuntu 24.04
- Docker & Docker Compose
- NVIDIA GPU + nvidia-container-toolkit（推奨）

### 事前準備

```bash
# NVIDIA Container Toolkit インストール（GPU使用時）
distribution=$(. /etc/os-release;echo $ID$VERSION_ID)
curl -s -L https://nvidia.github.io/nvidia-docker/gpgkey | sudo apt-key add -
curl -s -L https://nvidia.github.io/nvidia-docker/$distribution/nvidia-docker.list | \
  sudo tee /etc/apt/sources.list.d/nvidia-docker.list
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit
sudo systemctl restart docker
```

## ディレクトリ構成

```
ros2_turtlebot_demo/
├── scripts/                    # 操作スクリプト
│   ├── start.sh               # 基本起動
│   ├── stop.sh                # 終了
│   ├── rviz.sh                # RViz2起動
│   ├── teleop.sh              # キーボード操作
│   ├── slam.sh                # SLAM起動
│   ├── save_map.sh            # マップ保存
│   ├── nav2.sh                # Navigation2
│   └── shell.sh               # シェルアクセス
├── turtlebot3_docker/
│   ├── docker-compose.yml
│   ├── gazebo/
│   │   ├── Dockerfile
│   │   └── entrypoint.sh
│   ├── ros2_nodes/
│   │   ├── Dockerfile
│   │   └── entrypoint.sh
│   ├── rviz/
│   │   ├── Dockerfile
│   │   └── entrypoint.sh
│   ├── config/                # RViz設定ファイル等
│   └── maps/                  # SLAMで生成したマップ
├── README.md
└── demo.md                    # デモガイド
```

## クイックスタート

### 1. 環境設定

```bash
cd turtlebot3_docker
cp .env.example .env
```

必要に応じて`.env`を編集：

```bash
# ロボットモデル: burger / waffle / waffle_pi
TURTLEBOT3_MODEL=burger

# ROS2ドメインID
ROS_DOMAIN_ID=30

# UIスケール（0.5〜1.0、小さいほどUIが縮小）
QT_SCALE_FACTOR=0.5

# ワールド: empty_world / turtlebot3_world / turtlebot3_house
GAZEBO_WORLD=turtlebot3_world
```

### 2. ビルド

```bash
docker compose build
```

### 3. 起動

```bash
# 基本起動（Gazebo + ROS2ノード）
./scripts/start.sh

# オプション付き起動
./scripts/start.sh --teleop     # Teleop付き
./scripts/start.sh --slam       # SLAM付き
./scripts/start.sh --all        # 全サービス
./scripts/start.sh --build      # ビルド後に起動
```

### 4. 操作（別ターミナルで実行）

```bash
# RViz2（可視化）
./scripts/rviz.sh

# キーボード操作
./scripts/teleop.sh

# SLAM（地図作成）
./scripts/slam.sh

# マップ保存
./scripts/save_map.sh my_map

# Navigation2（自律移動）
./scripts/nav2.sh my_map

# ROS2シェルアクセス
./scripts/shell.sh
```

### 5. 終了

```bash
./scripts/stop.sh
```

## docker compose 直接操作

スクリプトを使わない場合：

```bash
cd turtlebot3_docker

# X11 アクセス許可（毎回必要）
xhost +local:docker

# 起動
docker compose up gazebo ros2_nodes

# RViz2（別ターミナル）
docker compose up --no-deps rviz

# Teleop（別ターミナル）
docker compose run --rm --no-deps --name tb3_teleop teleop

# SLAM（別ターミナル）
docker compose --profile slam up --no-deps slam

# 終了
docker compose down
```

## トラブルシューティング

### GUIが表示されない

```bash
# X11権限を確認
xhost +local:docker

# DISPLAY環境変数を確認
echo $DISPLAY
```

### トピックが見えない

```bash
# 両コンテナで確認
docker compose exec gazebo ros2 topic list
docker compose exec ros2_nodes ros2 topic list

# ROS_DOMAIN_IDが一致しているか確認
docker compose exec gazebo printenv | grep ROS_DOMAIN_ID
docker compose exec ros2_nodes printenv | grep ROS_DOMAIN_ID
```

### Gazeboが遅い

```bash
# GPU使用状況を確認
nvidia-smi

# コンテナ内でGPUを確認
docker compose exec gazebo nvidia-smi
```

### Qt/Wayland問題

環境変数 `QT_QPA_PLATFORM=xcb` が設定されていることを確認。

## 環境変数

`.env`ファイルで設定可能な変数：

| 変数 | デフォルト | 説明 |
|------|-----------|------|
| TURTLEBOT3_MODEL | burger | ロボットモデル (burger/waffle/waffle_pi) |
| ROS_DOMAIN_ID | 30 | ROS2ドメインID |
| RMW_IMPLEMENTATION | rmw_cyclonedds_cpp | DDSミドルウェア |
| QT_SCALE_FACTOR | 0.5 | UIスケール (0.5〜1.0) |
| GAZEBO_WORLD | turtlebot3_world | 使用するワールド |

## ワールド変更

`.env`の`GAZEBO_WORLD`を変更：

```bash
# 利用可能なワールド
GAZEBO_WORLD=empty_world        # 空の環境
GAZEBO_WORLD=turtlebot3_world   # デフォルト（障害物あり）
GAZEBO_WORLD=turtlebot3_house   # 室内環境
```

## 詳細なデモ手順

詳細なデモの実行手順は [demo.md](demo.md) を参照してください。
