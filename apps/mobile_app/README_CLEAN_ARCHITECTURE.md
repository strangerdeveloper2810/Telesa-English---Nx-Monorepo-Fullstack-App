# Flutter Mobile App - Clean Architecture

This Flutter mobile app follows Clean Architecture principles with proper separation of concerns.

## 🏗️ Architecture Overview

The app is structured using Clean Architecture with the following layers:

### 📁 Folder Structure

```
lib/
├── core/                           # Core functionality
│   ├── constants/                  # App constants
│   │   └── app_constants.dart
│   ├── errors/                     # Error handling
│   │   └── failures.dart
│   ├── network/                    # Network layer
│   │   └── api_client.dart
│   └── utils/                      # Utility classes
│       └── result.dart
├── features/                       # Feature modules
│   ├── auth/                       # Authentication feature
│   │   ├── data/                   # Data layer
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/                 # Domain layer
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       └── login_usecase.dart
│   │   └── presentation/           # Presentation layer
│   │       ├── pages/
│   │       │   └── login_page.dart
│   │       └── providers/
│   │           └── auth_provider.dart
│   ├── home/                       # Home feature
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart
│   ├── teacher/                    # Teacher feature
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── teacher_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── teacher_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_teachers_usecase.dart
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── teacher_list_page.dart
│   │       │   └── teacher_detail_page.dart
│   │       └── providers/
│   │           └── teacher_provider.dart
│   ├── lesson/                     # Lesson feature
│   └── account/                    # Account feature
├── shared/                         # Shared components
│   ├── models/                     # Data models
│   │   ├── user.dart
│   │   ├── teacher.dart
│   │   └── course.dart
│   ├── widgets/                    # Reusable widgets
│   │   ├── loading_widget.dart
│   │   └── error_widget.dart
│   └── services/                   # Shared services
└── main_clean.dart                 # Clean Architecture entry point
```

## 🎯 Clean Architecture Layers

### 1. **Core Layer** (`lib/core/`)

- **Constants**: App-wide constants and configuration
- **Errors**: Custom error classes and failure handling
- **Network**: API client and network utilities
- **Utils**: Helper classes and utilities

### 2. **Features Layer** (`lib/features/`)

Each feature follows the same structure:

#### **Domain Layer** (Business Logic)

- **Repositories**: Abstract interfaces for data access
- **Use Cases**: Business logic and validation rules

#### **Data Layer** (Data Access)

- **Repository Implementations**: Concrete implementations of domain repositories
- **Data Sources**: API calls, local storage, etc.

#### **Presentation Layer** (UI)

- **Pages**: Screen widgets
- **Providers**: State management using Provider pattern

### 3. **Shared Layer** (`lib/shared/`)

- **Models**: Data models used across features
- **Widgets**: Reusable UI components
- **Services**: Shared services and utilities

## 🔄 Data Flow

1. **UI** → **Provider** → **Use Case** → **Repository** → **API Client**
2. **API Client** → **Repository** → **Use Case** → **Provider** → **UI**

## 🚀 Key Features

### ✅ **Implemented**

- **Authentication**: Login with email/password
- **Teacher Listing**: Browse and view teachers
- **Teacher Details**: View teacher profiles and information
- **Home Dashboard**: Quick actions and recent activity
- **Clean Architecture**: Proper separation of concerns
- **State Management**: Provider pattern for state management
- **Error Handling**: Comprehensive error handling with custom failures
- **Loading States**: Loading indicators and error widgets
- **Responsive UI**: Mobile-first design with proper spacing

### 🔄 **In Progress**

- **Lesson Booking**: Book 1-on-1 lessons with teachers
- **Progress Tracking**: View learning progress and achievements
- **Account Management**: Profile settings and preferences
- **Message System**: Chat with teachers
- **Payment Integration**: Complete booking flow with payment

## 🛠️ Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.1.0 # HTTP requests
  provider: ^6.1.1 # State management
  shared_preferences: ^2.2.2 # Local storage
  intl: ^0.19.0 # Date picker
  flutter_svg: ^2.0.9 # SVG support
```

## 🏃‍♂️ Running the App

### **Clean Architecture Version**

```bash
flutter run lib/main_clean.dart
```

### **Original Version**

```bash
flutter run lib/main.dart
```

## 📱 Features Overview

### **Authentication**

- Email/password login
- Token-based authentication
- Persistent login state
- Demo mode (any email/password works)

### **Teacher Management**

- List all available teachers
- View teacher profiles with detailed information
- Teacher ratings and student count
- Specialties and experience display

### **Home Dashboard**

- Welcome message and quick actions
- Recent activity feed
- Navigation to different sections
- Clean and intuitive interface

## 🎨 UI/UX Features

- **Material Design**: Following Material Design guidelines
- **Responsive Layout**: Works on different screen sizes
- **Loading States**: Proper loading indicators
- **Error Handling**: User-friendly error messages
- **Navigation**: Bottom navigation with 5 main sections
- **Consistent Theming**: Purple color scheme matching brand

## 🔧 Development Guidelines

### **Adding New Features**

1. Create feature folder in `lib/features/`
2. Implement domain layer (repositories, use cases)
3. Implement data layer (repository implementations)
4. Implement presentation layer (pages, providers)
5. Add shared models if needed
6. Update main app with new providers

### **Code Organization**

- **Single Responsibility**: Each class has one responsibility
- **Dependency Inversion**: Depend on abstractions, not concretions
- **Interface Segregation**: Small, focused interfaces
- **Open/Closed**: Open for extension, closed for modification

### **Testing Strategy**

- **Unit Tests**: Test use cases and business logic
- **Widget Tests**: Test UI components
- **Integration Tests**: Test complete user flows

## 🚀 Future Enhancements

- **Offline Support**: Cache data for offline usage
- **Push Notifications**: Real-time notifications
- **Video Calls**: Integrated video calling for lessons
- **Payment Gateway**: Stripe/PayPal integration
- **Analytics**: User behavior tracking
- **Multi-language**: Internationalization support
- **Dark Mode**: Theme switching capability

## 📚 Learning Resources

- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Clean Architecture](https://pub.dev/packages/flutter_clean_architecture)
- [Provider Pattern](https://pub.dev/packages/provider)
- [Flutter Best Practices](https://docs.flutter.dev/development/ui/widgets-intro)

---

**Built with ❤️ using Flutter and Clean Architecture principles**
