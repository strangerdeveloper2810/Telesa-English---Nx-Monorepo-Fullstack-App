#!/usr/bin/env bash
set -euo pipefail
cd /var/www/html

if [ ! -f "composer.json" ]; then
  composer create-project laravel/laravel . "^13.0"
fi

# Ensure env
php -r '
$f=".env"; if (file_exists($f)) {
  $c=file_get_contents($f);
  $pairs=["SESSION_DRIVER=file","DB_CONNECTION=pgsql","DB_HOST=".(getenv("DB_HOST")?: "postgres"),"DB_PORT=5432","DB_DATABASE=".(getenv("POSTGRES_DB")?: "telesa"),"DB_USERNAME=".(getenv("POSTGRES_USER")?: "telesa"),"DB_PASSWORD=".(getenv("POSTGRES_PASSWORD")?: "telesa")];
  foreach ($pairs as $p) { $k=strtok($p,"="); $v=substr($p,strlen($k)+1); $c=preg_replace("/^$k=.*/m",$p,$c,1,$cnt); if(!$cnt) { $c.="\n$p"; } }
  file_put_contents($f,$c);
}'

php artisan key:generate || true
php artisan storage:link || true

composer require laravel/sanctum
php artisan vendor:publish --provider="Laravel\\Sanctum\\SanctumServiceProvider" --force

rm -f database/migrations/*create_users_table*.php || true

# Copy stubs
cp -R /opt/stubs/backend/app ./
mkdir -p ./database/migrations ./database/seeders ./routes
cp -R /opt/stubs/backend/database/* ./database/ || true
cp -R /opt/stubs/backend/routes/* ./routes/ || true

php artisan optimize:clear
php artisan migrate:fresh --seed --force

echo "[OK] Init done. Try: curl -i http://localhost:8080/api/ping"
