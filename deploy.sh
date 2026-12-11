#!/bin/bash
set -ex

cd "$(dirname "$0")"

docker build -t nginx-server ./nginx

docker rm -f nginx-cont 2>/dev/null || true

docker run -d --name nginx-cont -p 54321:80 \
    --restart unless-stopped nginx-server

docker ps -a
sleep 5
curl -f 127.0.0.1:54321
docker logs -n 10 nginx-cont
