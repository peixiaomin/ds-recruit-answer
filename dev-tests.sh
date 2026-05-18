#!/usr/bin/env bash
# dev-tests.sh — make dev-tests 的 Shell 回退脚本
# 当主机未安装 GNU Make 时，直接运行此脚本即可：
#   $ ./dev-tests.sh
#
# 也可直接运行本地测试（不依赖 Docker）：
#   $ ./dev-tests.sh --local

set -euo pipefail

cd "$(dirname "$0")"

if [ "${1:-}" = "--local" ]; then
    echo "==> 本地运行测试（不依赖 Docker）..."
    python -m unittest discover -s tests -v
else
    echo "==> 构建并启动容器..."
    docker compose build
    docker compose up -d --remove-orphans

    echo "==> 在容器内运行测试..."
    docker compose exec recruit make tests

    echo "==> 测试完成。运行 'make dev-down' 或 'docker compose down' 关闭容器。"
fi
