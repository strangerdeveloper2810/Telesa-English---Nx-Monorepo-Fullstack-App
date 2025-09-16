# Telesa English - Backend API

## 🎯 Project Overview

Telesa English Backend là pure API server được xây dựng với Laravel 11, cung cấp RESTful APIs cho frontend Vue.js SPA và Flutter mobile app. Backend này được thiết kế với kiến trúc **API-First** để đảm bảo scalability và maintainability.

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

- **Laravel**: 11.x với PHP 8.2+
- **Database**: MySQL 8.0 với Eloquent ORM
- **Authentication**: Laravel Sanctum (API tokens)
- **Validation**: Laravel Form Requests
- **Testing**: PHPUnit

### API Design

- **RESTful**: RESTful API design với proper HTTP status codes
- **JSON**: JSON responses cho tất cả endpoints
- **CORS**: Cross-Origin Resource Sharing support
- **Rate Limiting**: API rate limiting cho security

### Development Tools

- **Docker**: Containerization với Nginx + PHP-FPM
- **Composer**: Dependency management
- **Artisan**: Command-line interface
- **Tinker**: Interactive shell

## 📁 Project Structure

```
apps/backend-laravel/
├── app/
│   ├── Http/
│   │   ├── Controllers/        # API Controllers
│   │   │   ├── AuthController.php
│   │   │   ├── BookingController.php
│   │   │   ├── TeacherController.php
│   │   │   └── ...
│   │   ├── Middleware/        # Custom Middleware
│   │   └── Requests/           # Form Requests
│   ├── Models/                # Eloquent Models
│   │   ├── User.php
│   │   ├── Teacher.php
│   │   ├── Booking.php
│   │   └── ...
│   └── Services/              # Business Logic
├── database/
│   ├── migrations/            # Database Migrations
│   └── seeders/              # Demo Data Seeders
├── routes/
│   └── api.php               # API Routes
├── config/                   # Configuration Files
├── public/                   # Public Assets
├── storage/                  # File Storage
├── tests/                    # Test Files
├── docker-compose.yml        # Docker Configuration
├── composer.json             # PHP Dependencies
└── README.md                # This File
```

## 🔧 Development Setup

### Prerequisites

- PHP 8.2+
- Composer
- MySQL 8.0+
- Docker (optional)

### Quick Start with Docker

```bash
# Clone repository
git clone <repository-url>
cd apps/backend-laravel

# Start Docker services
docker-compose up -d

# Install dependencies
docker-compose exec php composer install

# Setup environment
docker-compose exec php cp .env.example .env
docker-compose exec php php artisan key:generate

# Database setup
docker-compose exec php php artisan migrate:fresh --seed

# Health check
curl -i http://localhost:8080/api/ping
```

### Manual Setup

```bash
# Install dependencies
composer install

# Environment setup
cp .env.example .env
php artisan key:generate

# Database setup
php artisan migrate:fresh --seed

# Start server
php artisan serve  # http://localhost:8000
```

## 📡 API Documentation

### Authentication Endpoints

| Method | Endpoint           | Description              |
| ------ | ------------------ | ------------------------ |
| `POST` | `/api/auth/login`  | User login               |
| `GET`  | `/api/me`          | Get current user profile |
| `POST` | `/api/auth/logout` | User logout              |

### Teachers & Courses

| Method | Endpoint                       | Description              |
| ------ | ------------------------------ | ------------------------ |
| `GET`  | `/api/teachers`                | List all teachers        |
| `GET`  | `/api/teachers/{id}`           | Get teacher details      |
| `GET`  | `/api/teachers/{id}/timeslots` | Get available time slots |
| `GET`  | `/api/courses`                 | List all courses         |
| `GET`  | `/api/courses/{id}`            | Get course details       |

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
# All tests
php artisan test

# Specific test suite
php artisan test --testsuite=Feature
php artisan test --testsuite=Unit

# With coverage
php artisan test --coverage
```

### Test Structure

```
tests/
├── Feature/              # Integration tests
│   ├── AuthTest.php
│   ├── BookingTest.php
│   └── ...
└── Unit/                 # Unit tests
    ├── UserTest.php
    ├── TeacherTest.php
    └── ...
```

## 🐳 Docker Configuration

### Services

- **Nginx**: Web server (port 8080)
- **PHP-FPM**: PHP processor
- **MySQL**: Database (port 3307)

### Docker Commands

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f

# Execute commands
docker-compose exec php php artisan [command]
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
- **bookings**: Lesson bookings and scheduling
- **transactions**: Payment transactions
- **lessons**: Individual lesson records

### Relationships

- Users → Teachers (1:1)
- Teachers → Bookings (1:many)
- Courses → Lessons (1:many)
- Users → Transactions (1:many)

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
DB_CONNECTION=mysql
DB_HOST=your-db-host
DB_PORT=3306
DB_DATABASE=telesa_english
DB_USERNAME=your-username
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
