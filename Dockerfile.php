FROM php:8.6-fpm

ARG PHP_TIMEZONE=UTC

# Laravel 13 (PHP 8.6) runtime dependencies.
# - libpq-dev    -> pdo_pgsql
# - libicu-dev   -> intl
# - libonig-dev  -> mbstring
# - libzip-dev   -> zip
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        unzip \
        libicu-dev \
        libonig-dev \
        libpq-dev \
        libzip-dev \
    && docker-php-ext-install -j"$(nproc)" intl mbstring pdo_pgsql zip \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
ENV COMPOSER_ALLOW_SUPERUSER=1

RUN ln -snf /usr/share/zoneinfo/"$PHP_TIMEZONE" /etc/localtime \
    && echo "$PHP_TIMEZONE" > /etc/timezone

WORKDIR /var/www/html

COPY docker/php-entrypoint.sh /usr/local/bin/php-entrypoint
RUN chmod +x /usr/local/bin/php-entrypoint

EXPOSE 9000
ENTRYPOINT ["php-entrypoint"]
CMD ["php-fpm"]
