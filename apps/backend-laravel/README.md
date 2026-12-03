# Telesa English - Backend API

## 🎯 Project Overview

Telesa English Backend là pure API server được xây dựng với Laravel 13.45 trên PHP 8.6, cung cấp RESTful APIs cho frontend Vue.js SPA và Flutter mobile app. Backend sử dụng PostgreSQL 19 và được thiết kế với kiến trúc **API-First** để đảm bảo scalability và maintainability.

## 🏗️ Architecture Philosophy

### ❌ Tại sao KHÔNG dùng Laravel Blade (SSR)?

**1. Performance & Scalability Issues**

- **Server Load**: SSR yêu cầu server render HTML cho mỗi request → tăng CPU/memory usage
- **Caching Complexity**: Khó cache hiệu quả với dynamic content và user-specific data
- **Scalability Bottleneck**: Không thể scale frontend và backend độc lập

**2. Development & Maintenance Problems**

- **Tight Coupling**: Frontend và backend bị ràng buộc chặt chẽ → khó maintain
- **Technology Lock-in**: Bị giới hạn trong Laravel ecosystem
- **Team Collaboration**: Frontend và backend developers phải làm việc trên cùng codebase

**3. Modern Web Standards**

- **SEO**: Google đã index JavaScript content tốt, không cần SSR cho SEO
- **Performance**: Modern browsers + CDN + caching strategies hiệu quả hơn SSR
- **User Experience**: SPA cung cấp UX mượt mà hơn với client-side routing

### ✅ Tại sao Pure API Backend?

**1. Separation of Concerns**

- **Backend**: Focus vào business logic, data processing, API design
- **Frontend**: Focus vào UI/UX, user interactions, state management
- **Clear Boundaries**: Mỗi team có responsibility rõ ràng

**2. Technology Flexibility**

- **Frontend**: Có thể dùng Vue, React, Angular hoặc bất kỳ framework nào
- **Backend**: Có thể migrate sang Node.js, Go, Python nếu cần
- **Independent Evolution**: Mỗi phần có thể evolve độc lập

**3. Scalability & Performance**

- **Horizontal Scaling**: Scale frontend và backend riêng biệt
- **CDN Optimization**: Static assets có thể cache trên CDN
- **Microservices Ready**: Dễ dàng split thành microservices

**4. Development Experience**

- **Parallel Development**: Frontend và backend teams làm việc song song
- **Technology Expertise**: Mỗi team focus vào technology stack họ giỏi nhất
- **Testing**: Dễ dàng mock API và test frontend độc lập

## 🚀 Tech Stack

### Core Framework

- **Laravel**: 13.45.0 với PHP 8.6.0
- **Database**: PostgreSQL 19 với Eloquent ORM
- **Authentication**: Laravel Sanctum 4.5.0 (API tokens)
- **Validation**: Laravel validation (inline trong controller)
- **Testing**: PHPUnit 12.5, Laravel Pint 1.32

### API Design

- **RESTful**: RESTful API design với proper HTTP status codes
- **JSON**: JSON responses cho tất cả endpoints
- **CORS**: Cross-Origin Resource Sharing support
- **Rate Limiting**: API rate limiting cho security

### Development Tools

- **Docker**: Docker Compose v2 với nginx 1.31 + PHP-FPM 8.6 (images `php:8.6-fpm`, `nginx:1.31-alpine`)
- **PHP extensions**: pdo_pgsql, pdo_sqlite, intl, mbstring, zip
- **Composer**: 2.11 (chạy trong container php)
- **Artisan**: Command-line interface
- **Tinker**: Interactive shell

## 📁 Project Structure

```
apps/backend-laravel/
├── app/
│   ├── Http/
│   │   └── Controllers/        # API Controllers (Auth, Booking, Teacher, ...)
│   ├── Models/                 # Eloquent Models (User, Teacher, Booking, ...)
│   └── Providers/              # Service Providers
├── database/
│   ├── migrations/             # Database Migrations
│   ├── factories/              # Model Factories
│   └── seeders/                # Demo Data Seeders
├── routes/
│   ├── api.php                 # API Routes
│   ├── web.php
│   └── console.php
├── config/                     # Configuration Files
├── public/                     # Public Assets
├── storage/                    # File Storage
├── tests/                      # Test Files
├── composer.json               # PHP Dependencies
├── phpunit.xml                 # PHPUnit Configuration
├── project.json                # Nx Project Configuration
└── README.md                   # This File
```

> `docker-compose.yml`, `Dockerfile.php`, `Dockerfile.nginx` và `nginx/default.conf` nằm ở repository root, không phải trong `apps/backend-laravel/`.

## 🔧 Development Setup

### Prerequisites

- **Docker** + **Docker Compose v2** (khuyến nghị): không cần cài PHP, Composer hay PostgreSQL trên máy
- **Node.js** 22.12+ (repo hiện được kiểm thử với Node.js 24) và **pnpm** 9.6 qua Corepack — chỉ cần nếu dùng lệnh Nx/pnpm từ repository root

### Quick Start with Docker

```bash
# Clone repository
git clone <repository-url>
cd Telesa-English-Nx-Monorepo-Fullstack-App

# Build + start Docker Compose stack (postgres + php + nginx)
docker compose up -d --build

# Install PHP dependencies
docker compose exec php composer install

# Setup environment
docker compose exec php cp .env.example .env
docker compose exec php php artisan key:generate

# Database setup (PostgreSQL 19, host port 5433)
docker compose exec php php artisan migrate:fresh --seed

# Health check
curl -i http://localhost:8080/api/ping
```

### Chạy không dùng Docker (tuỳ chọn)

Yêu cầu: PHP 8.6, Composer 2.11 và PostgreSQL 19 đang chạy local.

```bash
# Install dependencies
composer install

# Environment setup
cp .env.example .env
# Sửa DB_HOST=127.0.0.1, DB_PORT=5433 nếu dùng PostgreSQL từ Docker Compose
php artisan key:generate

# Database setup
php artisan migrate:fresh --seed

# Start server
php artisan serve  # http://localhost:8000
```

## 📡 API Documentation

### Health Check

| Method | Endpoint    | Description      |
| ------ | ----------- | ---------------- |
| `GET`  | `/api/ping` | API health check |

### Authentication Endpoints

| Method | Endpoint              | Description              |
| ------ | --------------------- | ------------------------ |
| `POST` | `/api/auth/register`  | User registration        |
| `POST` | `/api/auth/login`     | User login               |
| `GET`  | `/api/me`             | Get current user profile |

### Teachers & Courses

| Method | Endpoint                       | Description              |
| ------ | ------------------------------ | ------------------------ |
| `GET`  | `/api/teachers`                | List all teachers        |
| `GET`  | `/api/teachers/{id}`           | Get teacher details      |
| `GET`  | `/api/teachers/{id}/timeslots` | Get available time slots |
| `GET`  | `/api/courses`                 | List all courses         |
| `GET`  | `/api/courses/{id}`            | Get course details       |
| `GET`  | `/api/courses/{id}/lessons`    | Get course lessons       |
| `GET`  | `/api/student/progress`        | Student learning progress |
| `POST` | `/api/progress/lesson-complete` | Mark lesson complete    |

### Bookings & Payments

| Method | Endpoint                      | Description           |
| ------ | ----------------------------- | --------------------- |
| `POST` | `/api/bookings`               | Create new booking    |
| `GET`  | `/api/bookings`               | List user bookings    |
| `PUT`  | `/api/bookings/{id}/confirm`  | Confirm booking       |
| `PUT`  | `/api/bookings/{id}/complete` | Mark booking complete |
| `POST` | `/api/bookings/{id}/cancel`   | Cancel booking        |

### Admin Dashboard

| Method | Endpoint                                 | Description              |
| ------ | ---------------------------------------- | ------------------------ |
| `GET`  | `/api/admin/metrics/revenue`             | Revenue metrics          |
| `GET`  | `/api/admin/metrics/teacher-performance` | Teacher performance data |
| `GET`  | `/api/admin/transactions`                | Transaction history      |

### Teacher APIs

| Method | Endpoint                             | Description      |
| ------ | ------------------------------------ | ---------------- |
| `GET`  | `/api/teacher/bookings`              | Teacher bookings |
| `POST` | `/api/teacher/bookings/{id}/confirm` | Confirm booking  |
| `POST` | `/api/teacher/bookings/{id}/cancel`  | Cancel booking   |

## 🧪 Testing

### Run Tests

```bash
# All tests (trong container php, PHPUnit 12.5)
docker compose exec php php artisan test

# Hoặc chạy qua Nx từ repository root
pnpm nx test backend-laravel

# Specific test suite
docker compose exec php php artisan test --testsuite=Feature
docker compose exec php php artisan test --testsuite=Unit

# With coverage (cần Xdebug hoặc PCOV)
docker compose exec php php artisan test --coverage
```

### Test Structure

```
tests/
├── Feature/              # Integration tests
│   └── ExampleTest.php
├── Unit/                 # Unit tests
│   └── ExampleTest.php
└── TestCase.php          # Base test case
```

## 🐳 Docker Configuration

### Services

- **postgres**: PostgreSQL 19 (`postgres:19-alpine`) — host port `5433` → container `5432`, volume `postgres_data` mount tại `/var/lib/postgresql`
- **php**: PHP 8.6-FPM (`Dockerfile.php`) — extensions `pdo_pgsql`, `pdo_sqlite`, `intl`, `mbstring`, `zip`
- **nginx**: nginx 1.31 (`Dockerfile.nginx`) — phục vụ API tại http://localhost:8080

> `docker-compose.yml`, `Dockerfile.php`, `Dockerfile.nginx` và `nginx/default.conf` nằm ở repository root.

### Environment Templates

- `.env.docker` / `.env.example` (repository root): `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_PORT`, `HTTP_PORT`, `PHP_TIMEZONE`
- `apps/backend-laravel/.env.example`: `DB_CONNECTION=pgsql`, `DB_HOST=postgres`, `DB_PORT=5432`, `DB_DATABASE/USERNAME/PASSWORD=telesa`, `SESSION_DRIVER=file`, `CACHE_STORE=database`, `QUEUE_CONNECTION=database`

### Docker Commands

```bash
# Start services
docker compose up -d --build

# Stop services (thêm -v nếu muốn xóa cả volume dữ liệu)
docker compose down

# View logs
docker compose logs -f

# Execute commands
docker compose exec php php artisan <command>

# PostgreSQL shell
docker compose exec postgres psql -U telesa -d telesa
```

## 🔒 Security Features

### Authentication

- **Laravel Sanctum**: API token authentication
- **CSRF Protection**: Cross-site request forgery protection
- **Rate Limiting**: API rate limiting
- **Password Hashing**: Secure password hashing

### Data Protection

- **Input Validation**: Comprehensive input validation
- **SQL Injection Prevention**: Eloquent ORM protection
- **XSS Protection**: Cross-site scripting protection
- **CORS Configuration**: Cross-origin resource sharing

## 📊 Database Schema

### Core Tables

- **users**: User accounts (admin, teacher, student)
- **teachers**: Teacher profiles and information
- **courses**: Course catalog
- **bookings**: Lesson bookings and scheduling (kèm `payment_method`, `payment_status`)
- **lessons**: Individual lesson records
- **progress**: Learning progress theo course/lesson
- **notifications**: User notifications
- **personal_access_tokens**: Sanctum API tokens
- **cache**, **jobs**: Laravel framework tables

### Relationships

- Users → Teachers (1:1)
- Teachers → Bookings (1:many)
- Courses → Lessons (1:many)
- Users → Bookings (1:many)
- Users → Progress (1:many)

## 🔄 Chuyển dữ liệu từ MySQL sang PostgreSQL

Backend hiện dùng PostgreSQL 19 cho mọi môi trường; MySQL đã được loại bỏ.

**Cài mới**: chỉ cần `docker compose up -d --build`, `docker compose exec php composer install` rồi `docker compose exec php php artisan migrate:fresh --seed` (hoặc chạy `./start-demo.sh` từ repository root).

**Đã có dữ liệu MySQL**: dùng [pgloader](https://pgloader.readthedocs.io/) để chuyển trực tiếp:

```bash
pgloader mysql://user:pass@127.0.0.1:3306/telesa \
  postgresql://telesa:telesa@127.0.0.1:5433/telesa
```

Hoặc dump schema + data từ MySQL rồi import vào PostgreSQL. Sau khi import, chỉ chạy `php artisan migrate --force` nếu schema còn thiếu bảng, và kiểm tra/cập nhật sequence bằng `setval` để tránh trùng ID.

**SQL đặc thù MySQL** (ví dụ `DATE_FORMAT`) đã được thay bằng hàm tương đương của PostgreSQL (`to_char`).

Hướng dẫn đầy đủ: xem mục **Chuyển dữ liệu từ MySQL sang PostgreSQL** trong [README gốc](../../README.md).

## 🚀 Deployment

### Production Setup

```bash
# Install dependencies
composer install --optimize-autoloader --no-dev

# Environment configuration
cp .env.example .env
# Configure database, cache, queue settings

# Database migration
php artisan migrate --force

# Cache optimization
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### Environment Variables

```env
APP_ENV=production
APP_DEBUG=false
DB_CONNECTION=pgsql
DB_HOST=your-db-host
DB_PORT=5432
DB_DATABASE=telesa
DB_USERNAME=telesa
DB_PASSWORD=your-password
```

## 📈 Performance Optimization

### Caching Strategy

- **Config Cache**: `php artisan config:cache`
- **Route Cache**: `php artisan route:cache`
- **View Cache**: `php artisan view:cache`
- **Database Query Optimization**: Eloquent relationships

### Monitoring

- **Log Files**: Laravel logging system
- **Error Tracking**: Exception handling
- **Performance Metrics**: Query execution time
- **API Response Time**: Response time monitoring

## 🔮 Future Enhancements

### Planned Features

- **GraphQL API**: Alternative to REST for complex queries
- **WebSocket Support**: Real-time notifications
- **Microservices**: Split into smaller services
- **Event Sourcing**: Audit trail and event history
- **API Versioning**: Backward compatibility

### Scalability Improvements

- **Database Sharding**: Horizontal database scaling
- **Redis Caching**: Advanced caching strategies
- **Queue Workers**: Background job processing
- **Load Balancing**: Multiple server instances

## 🛠️ Development Guidelines

### Code Standards

- **PSR-12**: PHP coding standards
- **Laravel Conventions**: Follow Laravel best practices
- **SOLID Principles**: Object-oriented design principles
- **DRY Principle**: Don't repeat yourself

### API Design Principles

- **RESTful**: Follow REST conventions
- **Consistent**: Consistent response formats
- **Documented**: Comprehensive API documentation
- **Versioned**: API versioning strategy

---

_This backend provides a robust, scalable foundation for the Telesa English application with modern development practices and comprehensive API coverage._