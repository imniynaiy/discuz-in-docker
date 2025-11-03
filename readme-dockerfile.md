# Dockerfile 版

## 镜像打包方法
```
docker build -t discuz:v3 -f Dockerfile . 
#运行方法
docker run -d --name discuz -p 80:80 -it discuz:v3
```

## 提示
upload 目录请自行补充解压后的 Discuz! X - upload 文件夹