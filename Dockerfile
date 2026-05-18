FROM python:3.9-alpine

WORKDIR /srv

# 安装 make：容器内执行 make tests 时需要
RUN apk add --no-cache make

# 维持容器前台运行，替代仅靠 docker-compose tty:true 的脆弱方式
CMD ["tail", "-f", "/dev/null"]
