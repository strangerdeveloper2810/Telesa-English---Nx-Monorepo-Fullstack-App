# Telesa English - Modern Fullstack Application

## 🎯 Tổng Quan Dự Án

Telesa English là hệ thống quản lý học tiếng Anh trực tuyến được xây dựng với kiến trúc **Nx Monorepo**. Dự án này bao gồm 3 applications chính: Backend API (Laravel), Frontend Dashboard (Vue.js), và Mobile App (Flutter), tất cả được quản lý trong một workspace duy nhất với Nx.

## 🏗️ Architecture Decision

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

### ✅ Tại sao Client-Server Separation?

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

### 🎨 Tại sao TailwindCSS thay vì Less?

**1. Developer Experience**

- **Utility-First**: Viết CSS nhanh hơn với utility classes
- **No Context Switching**: Không cần chuyển đổi giữa HTML và CSS files
- **Consistent Design**: Design system tự động consistent

**2. Performance Benefits**

- **Purge CSS**: Tự động remove unused CSS → smaller bundle size
- **No Runtime**: CSS được generate tại build time → faster runtime
- **Tree Shaking**: Chỉ include CSS classes đã sử dụng

**3. Maintenance & Scalability**

- **Design System**: Built-in design tokens và spacing system
- **Responsive Design**: Mobile-first responsive utilities
- **Component Consistency**: Dễ maintain consistent UI components

**4. Modern Development**

- **Hot Reload**: Instant CSS updates trong development
- **Component-Based**: Perfect cho Vue.js component architecture
- **Customization**: Dễ dàng customize theme và design tokens

## 🏗️ Nx Monorepo Architecture

### ✅ Tại sao chọn Nx Monorepo?

**1. Unified Development Experience**

- **Single Repository**: Tất cả code trong một repo → dễ quản lý và versioning
- **Shared Dependencies**: Chia sẻ dependencies và configurations
- **Consistent Tooling**: Cùng một bộ tools cho tất cả projects
- **Atomic Changes**: Thay đổi có thể span across multiple projects

**2. Advanced Build System**

- **Dependency Graph**: Nx hiểu dependencies giữa các projects
- **Incremental Builds**: Chỉ build những gì thay đổi
- **Parallel Execution**: Build multiple projects song song
- **Smart Caching**: Cache build artifacts để tăng tốc

**3. Developer Productivity**

- **Code Generation**: Generate code với Nx generators
- **Affected Commands**: Chỉ run tests/build cho projects bị ảnh hưởng
- **Visual Graph**: Visualize project dependencies
- **Consistent Scripts**: Unified commands cho tất cả projects

## 📁 Monorepo Structure

```
Telesa-English-Nx-Monorepo-Fullstack-App/
├── apps/                           # Applications
│   ├── backend-laravel/           # Laravel 13 API Backend
│   ├── dashboard-vue/             # Vue 3 Frontend Dashboard
│   └── mobile_app/                # Flutter Mobile App
├── nginx/                         # Nginx config cho PHP-FPM
├── tools/                         # Shared Tools & Scripts
├── docker-compose.yml             # Docker Compose (postgres + php + nginx)
├── Dockerfile.php                 # PHP 8.6-FPM image
├── Dockerfile.nginx               # Nginx 1.31 image
├── .env.docker / .env.example     # Docker env templates
├── start-demo.sh                  # One-command demo setup
├── package.json                   # Root Package Configuration
├── pnpm-workspace.yaml            # PNPM Workspace Config
├── nx.json                        # Nx Configuration
└── README.md                      # This File
```

## 🚀 Quick Start

### Prerequisites

- **Docker** + **Docker Compose v2**: Bắt buộc cho backend (PostgreSQL 19, PHP 8.6-FPM, nginx 1.31) — không cần cài PHP, Composer hay PostgreSQL trên máy
- **Node.js**: 22.12+ (repo hiện được kiểm thử với Node.js 24) và **pnpm** 9.6 qua Corepack (`corepack enable`)
- **Flutter**: Cho mobile app development

### Clone & Setup

```bash
# Clone repository
git clone <repository-url>
cd Telesa-English-Nx-Monorepo-Fullstack-App

# Install dependencies (all projects)
pnpm install

# Quick Start with Demo Script (Recommended)
chmod +x start-demo.sh
./start-demo.sh

# OR khởi động backend thủ công
pnpm dev:backend
docker compose exec php composer install
docker compose exec php php artisan migrate:fresh --seed
```

### Environment (Docker)

Docker Compose đọc các biến trong file `.env` ở repository root (copy từ `.env.docker` hoặc `.env.example`):

- `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD` — mặc định `telesa` / `telesa` / `telesa`
- `POSTGRES_PORT` — cổng host PostgreSQL, mặc định `5433`
- `HTTP_PORT` — cổng host nginx, mặc định `8080`
- `PHP_TIMEZONE` — timezone của PHP, mặc định `Asia/Ho_Chi_Minh`

Backend dùng template riêng `apps/backend-laravel/.env.example` với `DB_CONNECTION=pgsql`, `DB_HOST=postgres`, `DB_PORT=5432`.

### Individual Project Commands

```bash
# Backend Laravel API (Docker Compose v2)
pnpm dev:backend          # docker compose up -d --build
pnpm stop:backend         # docker compose down (giữ container data/volume)
pnpm backend:migrate      # php artisan migrate:fresh --seed trong container
pnpm backend:artisan      # Mở php artisan trong container

# Frontend Vue Dashboard
pnpm dev:fe                  # Start dev server (http://localhost:5173)
pnpm build:fe               # Production build (dist/apps/dashboard-vue)
pnpm nx test dashboard-vue  # Vitest
pnpm nx lint dashboard-vue  # ESLint

# Mobile Flutter App
pnpm dev:mobile         # Run with hot reload
pnpm build:mobile       # Build APK
pnpm test:mobile        # Run tests
pnpm analyze:mobile     # Code analysis
pnpm clean:mobile       # Clean build artifacts
pnpm get:mobile         # Get dependencies
```

## 🚀 Quick Demo Setup

### Automated Demo Script

Cách dễ nhất để bắt đầu là sử dụng script demo có sẵn:

```bash
# Make script executable and run
chmod +x start-demo.sh
./start-demo.sh
```

**What the script does:**

- ✅ Build + start Docker Compose stack (PostgreSQL 19 + PHP 8.6-FPM + nginx 1.31)
- ✅ Cài PHP dependencies bằng Composer trong container
- ✅ Tạo `.env` và `APP_KEY` cho backend
- ✅ Chạy migrations và seeders trên PostgreSQL
- ✅ Kiểm tra health check `http://localhost:8080/api/ping`
- ✅ Cài pnpm dependencies và khởi động Vue dev server
- ✅ Hiển thị demo accounts và URLs

**Demo Accounts:**

- **Admin**: `admin@telesa.com` / `password` (Full CRM access)
- **Teacher**: `teacher@telesa.com` / `password` (Teacher dashboard access)
- **Student**: `student@telesa.com` / `password` (Mobile app only)

**Access URLs:**

- **CRM Dashboard**: http://localhost:5173 (Admin & Teacher only)
- **API**: http://localhost:8080/api
- **Health Check**: http://localhost:8080/api/ping
- **Database (PostgreSQL 19)**: localhost:5433 (telesa/telesa/telesa)

## 🔄 Chuyển dữ liệu từ MySQL sang PostgreSQL

Backend đã chuyển hoàn toàn sang **PostgreSQL 19**; MySQL không còn được hỗ trợ.

### Cài mới (chưa có dữ liệu)

Chạy migrations + seeders trên PostgreSQL là đủ:

```bash
./start-demo.sh
```

Hoặc thủ công:

```bash
docker compose up -d --build
docker compose exec php composer install
docker compose exec php cp .env.example .env
docker compose exec php php artisan key:generate
docker compose exec php php artisan migrate:fresh --seed
```

### Đã có dữ liệu MySQL

Dùng [pgloader](https://pgloader.readthedocs.io/) để chuyển trực tiếp:

```bash
pgloader mysql://user:pass@127.0.0.1:3306/telesa \
  postgresql://telesa:telesa@127.0.0.1:5433/telesa
```

Hoặc dump schema + data từ MySQL rồi import vào PostgreSQL. Sau khi import, chỉ chạy `php artisan migrate --force` nếu schema còn thiếu bảng; kiểm tra và cập nhật sequence bằng `setval` để tránh trùng ID.

> Các câu SQL đặc thù MySQL (ví dụ `DATE_FORMAT`) đã được thay bằng hàm tương đương của PostgreSQL (`to_char`).

## 🌱 Dữ liệu demo mở rộng (tuỳ chọn)

Seeder mặc định tạo dữ liệu tối thiểu. Nếu muốn dashboard có biểu đồ doanh thu "dày" hơn (12 teacher, 98 student, 6 khoá học, ~720 booking, ~1.200 progress, ~260 notification), chạy thêm:

```bash
docker compose exec -T php php artisan migrate:fresh --seed
docker compose exec -T php php /opt/tools/scripts/seed-extra-demo.php
```

Script nằm tại [tools/scripts/seed-extra-demo.php](tools/scripts/seed-extra-demo.php) và tự bỏ qua nếu DB đã có hơn 500 booking (dùng `--force` nếu vẫn muốn chạy lại). Tài khoản demo thêm: `teacher.demo1@telesa.com` … `teacher.demo12@telesa.com`, `student.demo1@telesa.com` … `student.demo98@telesa.com` (mật khẩu `password`).

## 📱 Applications Overview

### 🔧 Backend Laravel (`apps/backend-laravel/`)

**Purpose**: Pure API server cung cấp RESTful APIs cho frontend và mobile

**Tech Stack**:

- **Framework**: Laravel 13.45.0 với PHP 8.6.0 (Docker image `php:8.6-fpm`)
- **Database**: PostgreSQL 19 (Eloquent ORM)
- **Authentication**: Laravel Sanctum 4.5 (API tokens)
- **Testing**: PHPUnit 12.5, Laravel Pint 1.32
- **Composer**: 2.11 (trong container)
- **Containerization**: Docker Compose v2 với nginx 1.31 + PHP-FPM 8.6 (extensions: pdo_pgsql, pdo_sqlite, intl, mbstring, zip)

**Key Features**:

- ✅ RESTful API design với proper HTTP status codes
- ✅ Comprehensive authentication & authorization
- ✅ Database migrations và seeders
- ✅ API rate limiting và security
- ✅ Docker containerization
- ✅ Comprehensive testing với PHPUnit

**Available Commands**:

```bash
# Development (chạy từ repository root)
pnpm dev:backend                 # docker compose up -d --build
pnpm stop:backend                # docker compose down

# Database
pnpm backend:migrate             # migrate:fresh --seed trong container
pnpm backend:artisan             # php artisan trong container
docker compose exec php php artisan <command>   # Lệnh artisan cụ thể

# Testing
docker compose exec php php artisan test        # PHPUnit 12.5
pnpm nx test backend-laravel                    # Chạy test qua Nx
```

**Project Structure**:

```
apps/backend-laravel/
├── app/
│   ├── Http/
│   │   └── Controllers/        # API Controllers
│   ├── Models/                 # Eloquent Models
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
├── tests/                      # PHPUnit Tests
├── composer.json               # PHP Dependencies
├── phpunit.xml                 # PHPUnit Configuration
├── project.json                # Nx Project Config
└── README.md                   # Detailed Documentation
```

### 🎨 Frontend Dashboard (`apps/dashboard-vue/`)

**Purpose**: Vue.js SPA dashboard cho admin, teacher management

**Tech Stack**:

- **Framework**: Vue 3.5.47 + Composition API
- **Router**: Vue Router 4.6.5
- **Styling**: Tailwind CSS 3.4.19
- **State Management**: Vue Composables + @tanstack/vue-query
- **Build Tool**: Vite 8.4.1 + @vitejs/plugin-vue 6.1.1
- **Language**: TypeScript 6.0.3
- **Monorepo**: Nx 24.1.0
- **HTTP Client**: Axios
- **Testing & Lint**: Vitest 5.1.2, ESLint 10.16.0

**Key Features**:

- ✅ Multi-role dashboard (Admin, Teacher)
- ✅ Data visualization với Chart.js + ECharts
- ✅ Responsive design với TailwindCSS
- ✅ TypeScript support cho type safety
- ✅ Hot Module Replacement (HMR)
- ✅ Component-based architecture

**Available Commands**:

```bash
# Development
pnpm dev:fe                   # Start dev server (Vite, http://localhost:5173)

# Build
pnpm build:fe                # Production build (dist/apps/dashboard-vue)

# Testing & Linting (using nx directly)
pnpm nx test dashboard-vue         # Vitest 5.1
pnpm nx lint dashboard-vue         # ESLint 10
pnpm nx preview dashboard-vue      # Preview production build
```

**Project Structure**:

```
apps/dashboard-vue/
├── src/
│   ├── components/            # Vue Components
│   │   ├── admin/             # Admin Components
│   │   ├── auth/              # Authentication Components
│   │   ├── teacher/           # Teacher Components
│   │   └── ui/                # Shared UI Components
│   ├── composables/           # Vue Composables
│   ├── layouts/               # Admin & Teacher Layouts
│   ├── pages/                 # Page Components
│   ├── router/                # Vue Router Configuration
│   ├── services/              # API Services
│   ├── types/                 # TypeScript Definitions
│   ├── main.ts
│   └── style.css              # TailwindCSS Styles
├── index.html
├── package.json
├── project.json               # Nx Project Config
├── vite.config.ts
└── tsconfig.json
```

### 📱 Mobile App (`apps/mobile_app/`)

**Purpose**: Flutter mobile app cho students để browse courses và book lessons

**Tech Stack**:

- **Framework**: Flutter với Dart SDK ^3.8.0
- **Architecture**: Clean Architecture pattern
- **State Management**: Provider pattern
- **HTTP**: `http` package cho API calls
- **Storage**: SharedPreferences cho local data

**Key Features**:

- ✅ Clean Architecture implementation
- ✅ Provider state management
- ✅ API integration với Laravel backend
- ✅ Local data persistence
- ✅ Responsive UI design
- ✅ Cross-platform (iOS/Android)

**Available Commands**:

```bash
# Development
pnpm dev:mobile               # Run with hot reload

# Build
pnpm build:mobile            # Debug build

# Testing & Analysis
pnpm test:mobile             # Run Flutter tests
pnpm analyze:mobile          # Code analysis
pnpm clean:mobile            # Clean build artifacts
pnpm get:mobile              # Get dependencies

# Additional commands (using nx directly)
pnpm nx serve-clean mobile_app     # Run clean architecture version
pnpm nx build-release mobile_app   # Release build
```

**Project Structure**:

```
apps/mobile_app/
├── lib/
│   ├── core/                 # Constants, errors, network, utils
│   ├── features/             # Feature modules (auth, home, teacher)
│   ├── screens/              # Screen Components
│   ├── services/             # API Services
│   ├── shared/               # Shared Models & Widgets
│   ├── main.dart             # App entry point
│   └── main_clean.dart       # Clean Architecture Entry
├── pubspec.yaml
└── README_CLEAN_ARCHITECTURE.md
```

## 🔧 Development Commands

### Global Commands (All Projects)

```bash
# Install dependencies
pnpm install

# Build all projects
pnpm build

# Test all projects (backend cần Docker đang chạy)
pnpm test

# Lint all projects
pnpm lint

# Affected commands (only changed projects)
pnpm affected:build
pnpm affected:test
pnpm affected:lint
```

### Individual Project Commands

```bash
# Backend Laravel
pnpm dev:backend                 # Start Docker services (docker compose up -d --build)
pnpm backend:migrate             # Database setup (migrate:fresh --seed)
pnpm backend:artisan             # php artisan trong container
pnpm stop:backend                # Stop services (docker compose down)

# Frontend Vue
pnpm dev:fe                      # Development server
pnpm build:fe                    # Production build

# Mobile Flutter
pnpm dev:mobile                  # Run app
pnpm build:mobile                # Build APK
pnpm test:mobile                 # Run tests
```

### Nx Advanced Commands

```bash
# Show project graph
pnpm nx graph

# Show affected projects
pnpm nx graph --affected

# Run commands for affected projects only
pnpm nx affected --target=test

# Show project details
pnpm nx show project dashboard-vue

# List all projects
pnpm nx show projects
```

## 📡 API Integration

### Authentication Flow

```
Frontend/Mobile → Laravel API → PostgreSQL
     ↓
Sanctum API Token → Validation → Response
```

### Key API Endpoints

- **Health Check**: `/api/ping`
- **Authentication**: `/api/auth/login`, `/api/auth/register`, `/api/me`
- **Admin APIs**: `/api/admin/metrics/*`, `/api/admin/transactions`
- **Teacher APIs**: `/api/teacher/bookings`
- **Student APIs**: `/api/teachers`, `/api/courses`, `/api/bookings`, `/api/student/progress`
- **Notifications**: `/api/notifications`, `/api/notifications/{id}/read`

## 🧪 Testing Strategy

### Backend Testing

```bash
docker compose exec php php artisan test
# PHPUnit 12.5, chạy SQLite in-memory theo phpunit.xml
# hoặc: pnpm nx test backend-laravel
```

### Frontend Testing

```bash
pnpm nx test dashboard-vue
# Vitest 5.1 cho Vue components
```

### Mobile Testing

```bash
pnpm nx test mobile_app
# Flutter widget tests
```

## 🚀 Deployment Strategy

### Backend Deployment

- **Docker**: Containerized deployment
- **Database**: PostgreSQL 19 với proper migrations
- **API**: RESTful endpoints với authentication

### Frontend Deployment

- **Static Hosting**: CDN deployment cho Vue SPA
- **Build**: `pnpm build:fe`
- **Environment**: Configure API endpoints

### Mobile Deployment

- **App Stores**: iOS App Store + Google Play Store
- **Build**: `pnpm nx build-release mobile_app`
- **API**: Configure production endpoints

## 📈 Benefits Achieved

✅ **Monorepo Benefits**:

- Unified development experience
- Shared dependencies và configurations
- Atomic changes across projects
- Advanced build caching và optimization

✅ **Architecture Benefits**:

- Clear separation of concerns
- Technology flexibility
- Independent scaling
- Parallel development workflows

✅ **Developer Experience**:

- Hot reload cho tất cả projects
- Consistent tooling với Nx
- Visual dependency graph
- Smart caching và incremental builds

## 🔮 Future Enhancements

### Nx Monorepo Improvements

- **Micro-frontends**: Split frontend thành smaller applications
- **Shared Libraries**: Extract common code thành shared libraries
- **Advanced Caching**: Distributed caching với Nx Cloud
- **CI/CD Integration**: Automated testing và deployment

### Application Features

- **Real-time**: WebSocket integration
- **PWA**: Progressive Web App features
- **GraphQL**: Alternative API layer
- **Microservices**: Split backend thành smaller services

---

**🚀 Built with Nx Monorepo for modern fullstack development with advanced build optimization, dependency management, and unified developer experience.**

_This architecture provides the foundation for a scalable, maintainable, and performant modern web application with the power of Nx monorepo management._