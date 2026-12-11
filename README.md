# Лабораторная работа 7

Docker basics.

## Ход работы

Работал на первой виртуалке под пользователем andre.

Установил Docker и запустил сервис.

```bash
sudo apt update
sudo apt install docker.io -y
sudo systemctl enable --now docker
sudo systemctl status docker
sudo docker run hello-world
```

Получил Hello from Docker!, значит Docker работает.

Создал каталог для проекта.

```bash
mkdir -p ~/lab7/nginx/nginx-conf
cd ~/lab7
```

В [index.html](nginx/index.html) сделал обычную страницу с приветствием.

В [nginx.conf](nginx/nginx-conf/nginx.conf) указал 80 порт и каталог /var/www/html из которого nginx берет страницу.

В [Dockerfile](nginx/Dockerfile) взял за основу готовый образ nginx, скопировал страницу и конфиг внутрь образа. Через RUN nginx -t проверяется конфиг, через CMD запускается nginx.

```bash
sudo docker build -t nginx-server ./nginx
sudo docker images
```

Образ nginx-server собрался без ошибок.

Запустил контейнер с пробросом порта 54321 на 80 порт внутри контейнера.

```bash
sudo docker run -d --name nginx-cont -p 54321:80 --restart unless-stopped nginx-server
sudo docker ps -a
curl 127.0.0.1:54321
sudo docker logs -n 10 nginx-cont
```

## Скрипт запуска

В [deploy.sh](deploy.sh) перенес сборку образа и запуск контейнера. При повторном запуске старый контейнер удаляется и создается новый.

```bash
chmod +x deploy.sh
sudo ./deploy.sh
```

При сборке Docker использовал кеш. Curl вывел страницу Hello from Docker!, в логах nginx получил GET / HTTP/1.1 200.

## Вывод

Собрал свой образ nginx, запустил контейнер с пробросом порта и сделал скрипт для его пересоздания.
