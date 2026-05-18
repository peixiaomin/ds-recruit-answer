.PHONY: tests dev-build dev-up dev-attach dev-down dev-clean dev-tests

# ---- 本地直接测试（不依赖容器）----
tests:
	python -m unittest tests/*.py

# ---- 容器开发环境 ----
## 构建镜像
dev-build:
	docker compose build

## 启动开发环境
# 注意：已移除 --compatibility 标志，Docker Compose v2 中不再需要，
# deploy.resources 在非 Swarm 模式下会被忽略，不影响开发使用。
dev-up: dev-build
	docker compose up -d --remove-orphans

## 连接进入开发环境
dev-attach: dev-up
	docker compose exec recruit sh

## 关闭开发环境
dev-down:
	docker compose down --remove-orphans

## 清除开发环境
dev-clean: dev-down
	docker compose rm -fv
	docker container prune -f
	docker image prune -f

# ---- 容器内运行测试 ----
# 依赖 Docker 环境；若主机未安装 GNU Make，可使用 ./dev-tests.sh 替代。
dev-tests: dev-up
	docker compose exec recruit make tests
