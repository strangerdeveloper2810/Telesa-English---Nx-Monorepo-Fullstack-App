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
telesa_monorepo_v3/
├── apps/                           # Applications
│   ├── backend-laravel/           # Laravel API Backend
│   ├── dashboard-vue/             # Vue.js Frontend Dashboard
│   └── mobile_app/                # Flutter Mobile App
├── tools/                         # Shared Tools & Scripts
├── node_modules/                  # Shared Dependencies
├── package.json                   # Root Package Configuration
├── pnpm-workspace.yaml           # PNPM Workspace Config
├── nx.json                        # Nx Configuration
└── README.md                      # This File
```

## 🚀 Quick Start

### Prerequisites

- **Node.js**: 18+ với pnpm
- **Docker**: Cho Laravel backend
- **Flutter**: Cho mobile app development

### Clone & Setup

```bash
# Clone repository
git clone <repository-url>
cd telesa_monorepo_v3

# Install dependencies (all projects)
pnpm install

# Quick Start with Demo Script (Recommended)
chmod +x start-demo.sh
./start-demo.sh

# OR Manual Setup
pnpm dev:backend
```

### Individual Project Commands

```bash
# Backend Laravel API
pnpm dev:backend          # Start Docker services
pnpm stop:backend         # Stop Docker services
pnpm backend:migrate      # Run migrations + seeders
pnpm backend:artisan [cmd] # Run Laravel artisan commands

# Frontend Vue Dashboard
pnpm dev:fe              # Start dev server
pnpm build:fe           # Production build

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

- ✅ Starts Docker services (Laravel backend)
- ✅ Installs PHP dependencies
- ✅ Sets up environment variables
- ✅ Runs database migrations và seeders
- ✅ Tests API endpoints
- ✅ Starts Vue.js dashboard
- ✅ Displays demo accounts và URLs

**Demo Accounts:**

- **Admin**: `admin@telesa.com` / `password` (Full CRM access)
- **Teacher**: `teacher@telesa.com` / `password` (Teacher dashboard access)
- **Student**: `student@telesa.com` / `password` (Mobile app only)

**Access URLs:**

- **CRM Dashboard**: http://localhost:5173 (Admin & Teacher only)
- **API**: http://localhost:8080/api
- **Database**: localhost:3307 (root/password)

## 📱 Applications Overview

### 🔧 Backend Laravel (`apps/backend-laravel/`)

**Purpose**: Pure API server cung cấp RESTful APIs cho frontend và mobile

**Tech Stack**:

- **Framework**: Laravel 11.x với PHP 8.2+
- **Database**: MySQL 8.0 với Eloquent ORM
- **Authentication**: Laravel Sanctum (API tokens)
- **Containerization**: Docker với Nginx + PHP-FPM

**Key Features**:

- ✅ RESTful API design với proper HTTP status codes
- ✅ Comprehensive authentication & authorization
- ✅ Database migrations và seeders
- ✅ API rate limiting và security
- ✅ Docker containerization
- ✅ Comprehensive testing với PHPUnit

**Available Commands**:

```bash
# Development
pnpm dev:backend                 # Start Docker services
pnpm stop:backend                # Stop Docker services

# Database
pnpm backend:migrate             # Run migrations + seeders
pnpm backend:artisan [cmd]       # Run Laravel artisan commands

# Testing (using nx directly)
nx test backend-laravel          # Run PHPUnit tests
```

**Project Structure**:

```
apps/backend-laravel/
├── app/
│   ├── Http/Controllers/        # API Controllers
│   ├── Models/                  # Eloquent Models
│   └── Services/               # Business Logic
├── database/
│   ├── migrations/             # Database Migrations
│   └── seeders/               # Demo Data Seeders
├── routes/api.php             # API Routes
├── docker-compose.yml         # Docker Configuration
└── README.md                  # Detailed Documentation
```

### 🎨 Frontend Dashboard (`apps/dashboard-vue/`)

**Purpose**: Vue.js SPA dashboard cho admin, teacher management

**Tech Stack**:

- **Framework**: Vue 3 + Composition API
- **Router**: Vue Router 4
- **Styling**: TailwindCSS
- **State Management**: Pinia
- **Build Tool**: Vite
- **HTTP Client**: Axios

**Key Features**:

- ✅ Multi-role dashboard (Admin, Teacher)
- ✅ Real-time data visualization với Chart.js
- ✅ Responsive design với TailwindCSS
- ✅ TypeScript support cho type safety
- ✅ Hot Module Replacement (HMR)
- ✅ Component-based architecture

**Available Commands**:

```bash
# Development
pnpm dev:fe                   # Start dev server (Vite)

# Build
pnpm build:fe                # Production build

# Testing & Linting (using nx directly)
nx test dashboard-vue         # Run Vitest tests
nx lint dashboard-vue         # Run ESLint
nx preview dashboard-vue      # Preview production build
```

**Project Structure**:

```
apps/dashboard-vue/
├── src/
│   ├── components/            # Vue Components
│   │   ├── auth/             # Authentication Components
│   │   ├── admin/            # Admin-specific Components
│   │   └── shared/           # Shared Components
│   ├── views/                # Page Components
│   ├── router/               # Vue Router Configuration
│   ├── services/             # API Services
│   ├── composables/          # Vue Composables
│   ├── types/                # TypeScript Definitions
│   └── style/                # TailwindCSS Styles
├── package.json
├── vite.config.ts
└── tsconfig.json
```

### 📱 Mobile App (`apps/mobile_app/`)

**Purpose**: Flutter mobile app cho students để browse courses và book lessons

**Tech Stack**:

- **Framework**: Flutter 3.0+ với Dart
- **Architecture**: Clean Architecture pattern
- **State Management**: Provider pattern
- **HTTP**: Dio package cho API calls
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
nx serve-clean mobile_app     # Run clean architecture version
nx build-release mobile_app   # Release build
```

**Project Structure**:

```
apps/mobile_app/
├── lib/
│   ├── screens/              # Screen Components
│   ├── services/             # API Services
│   ├── components/           # Reusable Widgets
│   ├── router/               # Navigation
│   ├── style/                # App Styling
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

# Test all projects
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
pnpm dev:backend                 # Start Docker services
pnpm backend:migrate             # Database setup
pnpm stop:backend                # Stop services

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
nx graph

# Show affected projects
nx affected:graph

# Run commands for affected projects only
nx affected --target=test

# Generate new project
nx g @nx/react:app my-new-app

# Show project details
nx show project dashboard-vue
```

## 📡 API Integration

### Authentication Flow

```
Frontend/Mobile → Laravel API → Database
     ↓
JWT/Session Token → Validation → Response
```

### Key API Endpoints

- **Authentication**: `/api/auth/login`, `/api/auth/logout`, `/api/me`
- **Admin APIs**: `/api/admin/metrics/*`, `/api/admin/transactions`
- **Teacher APIs**: `/api/teacher/bookings`, `/api/teacher/schedule`
- **Student APIs**: `/api/teachers`, `/api/courses`, `/api/bookings`

## 🧪 Testing Strategy

### Backend Testing

```bash
nx test backend-laravel
# Runs PHPUnit tests for API endpoints
```

### Frontend Testing

```bash
nx test dashboard-vue
# Runs Vitest for Vue components
```

### Mobile Testing

```bash
nx test mobile_app
# Runs Flutter widget tests
```

## 🚀 Deployment Strategy

### Backend Deployment

- **Docker**: Containerized deployment
- **Database**: MySQL với proper migrations
- **API**: RESTful endpoints với authentication

### Frontend Deployment

- **Static Hosting**: CDN deployment cho Vue SPA
- **Build**: `pnpm build:fe`
- **Environment**: Configure API endpoints

### Mobile Deployment

- **App Stores**: iOS App Store + Google Play Store
- **Build**: `nx build-release mobile_app`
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
