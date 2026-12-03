#!/bin/sh
# Ensure the mounted Laravel runtime directories are writable by php-fpm (www-data).
# This matters on Linux hosts where bind-mounted files are owned by the host user.
set -e

if [ "$(id -u)" = "0" ]; then
    chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache 2>/dev/null || true
fi

exec docker-php-entrypoint "$@"
