FROM centos:8
LABEL maintainer=“monkeye <monkeye@discuz.vip>"
    
ENV PHP_VERSION=8.1
ENV LANG=C.UTF-8

RUN ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

RUN rm /etc/yum.repos.d/*.repo \
    && curl https://mirrors.aliyun.com/repo/Centos-vault-8.5.2111.repo --output /etc/yum.repos.d/CentOS-Base.repo \
    && yum clean all && yum makecache && yum clean packages \
    && yum install -y openssl-devel gcc-c++ make autoconf zip unzip git lsof telnet vim wget \
    && dnf module reset php \
    && dnf install epel-release -y \
    && dnf install https://dl.fedoraproject.org/pub/epel/epel-release-latest-8.noarch.rpm -y \
    && wget http://rpms.famillecollet.com/enterprise/remi-release-8.rpm \
    && rpm -ivh remi-release-8.rpm --nodeps --force \
    && yes y|dnf module enable php:remi-${PHP_VERSION} -y \
    && dnf install php php-opcache php-devel php-mbstring php-mcrypt php-mysqlnd php-mysql php-odbc php-pdo php-mysqli php-gd php-pecl-imagick php-xml php-pear php-bcmath php-pecl-redis php-fpm -y \
    && rm -rf /remi-release-8.rpm \
    && yum install -y nginx \
    && groupadd www \
    && useradd -g www -s /sbin/nologin www \
    && yum clean all

# Copy
COPY nginx.conf /etc/nginx/nginx.conf
COPY www.conf /etc/php-fpm.d/www.conf
COPY php.ini /etc/php.ini
RUN mkdir /run/php-fpm && rm /usr/share/nginx/html/* -rf
ADD upload/ /usr/share/nginx/html/
RUN chown www:www -R /usr/share/nginx/html/
COPY run.sh /mnt/run.sh
RUN chmod 755 /mnt/run.sh
RUN chmod -R 777 /usr/share/nginx/html/data
RUN chmod -R 777 /usr/share/nginx/html/config
RUN chmod -R 777 /usr/share/nginx/html/uc_client/data
RUN chmod -R 777 /usr/share/nginx/html/uc_server/data

EXPOSE 80
CMD ["/mnt/run.sh"]
