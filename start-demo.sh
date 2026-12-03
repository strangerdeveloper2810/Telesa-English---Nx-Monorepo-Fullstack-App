#!/usr/bin/env bash
set -euo pipefail

# Always run from the repository root, no matter where the script is called from.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🚀 Starting Telesa English Demo System..."

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status()  { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error()   { echo -e "${RED}[ERROR]${NC} $1"; }

if ! docker info > /dev/null 2>&1; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

if [ ! -f .env ]; then
    print_status "Creating .env from .env.docker..."
    cp .env.docker .env
fi

# Export compose variables (POSTGRES_*, HTTP_PORT, PHP_TIMEZONE) for this script.
set -a
# shellcheck disable=SC1091
. ./.env
set +a

print_status "Building and starting Docker services (postgres + php + nginx)..."
docker compose up -d --build

print_status "Waiting for PostgreSQL to become healthy..."
for _ in $(seq 1 60); do
    if docker compose exec -T postgres pg_isready -U "${POSTGRES_USER:-telesa}" -d "${POSTGRES_DB:-telesa}" > /dev/null 2>&1; then
        break
    fi
    sleep 2
done

print_success "Docker services started successfully!"

print_status "Installing PHP dependencies (composer install)..."
docker compose exec -T php composer install --no-interaction --prefer-dist

print_status "Preparing environment (.env, app key)..."
docker compose exec -T php sh -lc 'if [ ! -f .env ]; then cp .env.example .env; fi && php artisan key:generate --force'

print_status "Running database migrations and seeding demo data..."
docker compose exec -T php php artisan migrate:fresh --seed --force

print_success "PostgreSQL database setup completed!"

print_status "Testing API endpoints..."
if curl -s "http://localhost:${HTTP_PORT:-8080}/api/ping" | grep -q "pong"; then
    print_success "API is responding correctly!"
else
    print_warning "API test failed, but services are running."
fi

echo ""
echo "🎉 Telesa English Demo System is ready!"
echo ""
echo "📊 Dashboard URLs:"
echo "   Admin Dashboard: http://localhost:5173 (admin@telesa.com / password)"
echo "   Teacher Dashboard: http://localhost:5173 (teacher@telesa.com / password)"
echo ""
echo "🔌 API Endpoints:"
echo "   API Base URL: http://localhost:${HTTP_PORT:-8080}/api"
echo "   Health Check: http://localhost:${HTTP_PORT:-8080}/api/ping"
echo ""
echo "📱 Mobile App:"
echo "   Run: cd apps/mobile_app && flutter run"
echo "   Demo Account: student@telesa.com / password"
echo ""
echo "🗄️ Database (PostgreSQL 19):"
echo "   Host: localhost:${POSTGRES_PORT:-5433}"
echo "   Database: ${POSTGRES_DB:-telesa}"
echo "   Username: ${POSTGRES_USER:-telesa}"
echo "   Password: ${POSTGRES_PASSWORD:-telesa}"
echo ""
echo "📋 Demo Accounts:"
echo "   Admin: admin@telesa.com / password"
echo "   Teacher: teacher@telesa.com / password"
echo "   Student: student@telesa.com / password"
echo ""
echo "🛠️ Useful Commands:"
echo "   View logs: docker compose logs -f"
echo "   Stop services: docker compose down"
echo "   Restart services: docker compose restart"
echo "   Open psql: docker compose exec postgres psql -U telesa -d telesa"
echo ""
echo "📖 For detailed documentation, see README.md"
echo ""

print_status "Starting Dashboard (Vue 3 + Vite 8)..."
if [ ! -d node_modules ]; then
    if command -v pnpm >/dev/null 2>&1; then
        print_status "Installing workspace deps with pnpm..."
        pnpm install
    else
        print_error "pnpm is required. Install it from https://pnpm.io/installation"
        exit 1
    fi
fi

pnpm dev:fe > /dev/null 2>&1 &
print_success "Dashboard starting at http://localhost:5173"

print_success "Demo system is ready! 🚀"