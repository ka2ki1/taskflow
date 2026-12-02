FROM php:8.4-fpm-alpine

# PHP の拡張機能（MySQL 接続、Redis、国際化など）
COPY --from=mlocati/php-extension-installer:latest /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions pdo_mysql bcmath intl zip opcache pcntl redis

# Composer（PHP のパッケージ管理ツール）
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# PHP の設定
COPY docker/php/php.ini /usr/local/etc/php/conf.d/zz-app.ini

# コンテナ内のユーザー(www-data)の ID を、手元のユーザーと同じにする
ARG UID=1000
ARG GID=1000
RUN apk add --no-cache shadow \
 && groupmod -o -g ${GID} www-data \
 && usermod  -o -u ${UID} -g www-data www-data

WORKDIR /var/www/backend
USER www-data
CMD ["php-fpm"]
