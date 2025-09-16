#!/bin/bash

echo "🚀 Starting Telesa English Demo System..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

# Start Docker services
print_status "Starting Docker services (backend-laravel)..."
pushd apps/backend-laravel > /dev/null
docker-compose up -d

# Wait for services to be ready
print_status "Waiting for services to be ready..."
sleep 10

# Check if services are running
if ! docker-compose ps | grep -q "Up"; then
    print_error "Some services failed to start. Check docker-compose logs."
    popd > /dev/null
    exit 1
fi

print_success "Docker services started successfully!"

print_status "Installing PHP dependencies (composer install)..."
docker-compose exec php composer install

print_status "Preparing environment (.env, app key)..."
docker-compose exec php /bin/sh -lc 'if [ ! -f .env ]; then cp .env.example .env; fi && php artisan key:generate || true'

print_status "Running database migrations..."
docker-compose exec php php artisan migrate --force

print_status "Seeding database with demo data..."
docker-compose exec php php artisan db:seed --force

print_success "Database setup completed!"

# Test API
print_status "Testing API endpoints..."
if curl -s http://localhost:8080/api/ping | grep -q "pong"; then
    print_success "API is responding correctly!"
else
    print_warning "API test failed, but services are running."
fi

popd > /dev/null

# Display demo information
echo ""
echo "🎉 Telesa English Demo System is ready!"
echo ""
echo "📊 Dashboard URLs:"
echo "   Admin Dashboard: http://localhost:5173 (admin@telesa.com / password)"
echo "   Teacher Dashboard: http://localhost:5173 (teacher@telesa.com / password)"
echo ""
echo "🔌 API Endpoints:"
echo "   API Base URL: http://localhost:8080/api"
echo "   Health Check: http://localhost:8080/api/ping"
echo ""
echo "📱 Mobile App:"
echo "   Run: cd apps/mobile_app && flutter run"
echo "   Demo Account: student@telesa.com / password"
echo ""
echo "🗄️ Database:"
echo "   MySQL: localhost:3307"
echo "   Username: root"
echo "   Password: password"
echo ""
echo "📋 Demo Accounts:"
echo "   Admin: admin@telesa.com / password"
echo "   Teacher: teacher@telesa.com / password"
echo "   Student: student@telesa.com / password"
echo ""
echo "🛠️ Useful Commands:"
echo "   View logs: docker-compose logs -f"
echo "   Stop services: docker-compose down"
echo "   Restart services: docker-compose restart"
echo ""
echo "📖 For detailed documentation, see README.md"
echo ""

# Check if dashboard dependencies are installed
print_status "Starting Dashboard (Vue 3)..."
pushd apps/dashboard-vue > /dev/null
if [ ! -d node_modules ]; then
  if command -v pnpm >/dev/null 2>&1; then
    print_status "Installing dashboard deps with pnpm..."
    pnpm install
  else
    print_status "Installing dashboard deps with npm (pnpm not found)..."
    npm install
  fi
fi

if command -v pnpm >/dev/null 2>&1; then
  pnpm run dev >/dev/null 2>&1 &
else
  npm run dev >/dev/null 2>&1 &
fi
popd > /dev/null
print_success "Dashboard started at http://localhost:5173"

print_success "Demo system is ready! 🚀"
