FROM php:8.3-fpm
ARG PHP_TIMEZONE=UTC
RUN apt-get update && apt-get install -y git unzip libpng-dev libonig-dev libxml2-dev libzip-dev libicu-dev libjpeg-dev libfreetype6-dev     && docker-php-ext-configure intl     && docker-php-ext-install pdo pdo_mysql intl zip     && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
RUN ln -snf /usr/share/zoneinfo/$PHP_TIMEZONE /etc/localtime && echo $PHP_TIMEZONE > /etc/timezone
WORKDIR /var/www/html
RUN usermod -u 1000 www-data && groupmod -g 1000 www-data && chown -R www-data:www-data /var/www
USER www-data
CMD ["php-fpm"]
