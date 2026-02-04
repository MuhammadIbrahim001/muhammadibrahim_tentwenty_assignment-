# 🎬 Movie Booking App

A modern Flutter application for browsing movies and booking cinema tickets, powered by The Movie Database (TMDb) API.

## 📥 Download & Demo

- **📹 [Watch Demo Video](https://drive.google.com/file/d/1OPfh-Cr92npPtoLfNeEV-kFUIriNYcjK/view?usp=drivesdk)** - See the app in action
- **📱 [Download APK](https://drive.google.com/file/d/1A6a8kgdShBkRrqP5WGaM76oWKmzNZGF9/view?usp=sharing)** - Install and try it yourself

## ✨ Features

### Core Features
- **Movie Discovery**: Browse upcoming movies with beautiful poster displays
- **Movie Details**: View comprehensive information including trailers, images, and descriptions
- **Smart Search**: Search movies with real-time filtering and shimmer loading effects
- **Ticket Booking**: Complete booking flow with date and seat selection
- **Interactive Seat Map**: Zoom and pan-enabled cinema hall layout with VIP seat options

### UI/UX Highlights
- 🎨 Clean and modern Material Design interface
- ⚡ Shimmer loading effects for better perceived performance
- 🖼️ Cached network images for optimal performance
- 📱 Responsive design using ScreenUtil
- 🎭 Smooth navigation with bottom tab bar
- 🔍 Real-time search with grid and list views

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/
│   ├── constants/         # App-wide constants (colors, strings, API)
│   ├── error/            # Error handling and failures
│   └── usecases/         # Base use case classes
├── features/
│   └── movies/
│       ├── data/
│       │   ├── datasources/    # Remote data sources (API calls)
│       │   ├── models/         # Data models
│       │   └── repositories/   # Repository implementations
│       ├── domain/
│       │   ├── entities/       # Business entities
│       │   ├── repositories/   # Repository interfaces
│       │   └── usecases/       # Business logic use cases
│       └── presentation/
│           ├── bloc/           # State management (BLoC/Cubit)
│           ├── pages/          # UI screens
│           └── widgets/        # Reusable UI components
└── config/
    └── routes/          # App routing configuration
```

### Key Architectural Patterns
- **Clean Architecture**: Separation of data, domain, and presentation layers
- **Repository Pattern**: Abstract data sources from business logic
- **BLoC Pattern**: State management using flutter_bloc
- **Dependency Injection**: Using get_it for dependency management

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- A TMDb API key ([Get one here](https://www.themoviedb.org/settings/api))

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd movie_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Key**
   
   Open `lib/core/constants/api_constants.dart` and add your TMDb API token:
   ```dart
   static const String apiToken = 'YOUR_TMDB_API_TOKEN_HERE';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
No additional setup required. Internet permission is already configured in `AndroidManifest.xml`.

#### iOS
No additional setup required.



## 📦 Dependencies

### Core Dependencies
- **flutter_bloc** (^8.1.6) - State management
- **dio** (^5.9.1) - HTTP client for API calls
- **cached_network_image** (^3.5.0) - Image caching and loading
- **shimmer** (^3.0.0) - Loading placeholder effects
- **go_router** (^15.2.1) - Declarative routing
- **flutter_screenutil** (^5.10.2) - Responsive UI sizing

### Utility Dependencies
- **equatable** (^2.0.7) - Value equality
- **dartz** (^0.10.1) - Functional programming (Either type)
- **get_it** (^8.0.5) - Service locator for DI
- **youtube_player_flutter** (^9.1.2) - Video playback

## 🎯 Key Use Cases

1. **GetUpcomingMovies**: Fetch upcoming movies from TMDb
2. **GetMovieDetail**: Retrieve detailed movie information
3. **GetMovieImages**: Fetch movie posters and backdrops
4. **GetMovieTrailer**: Get YouTube trailer for movies

## 📱 App Structure

### Main Screens
- **Movies Page**: Grid/List view of upcoming movies with search
- **Movie Detail Page**: Detailed view with images, overview, and trailer
- **Search Page**: Real-time movie search with filters
- **Select Date Page**: Choose showtime for booking
- **Select Seat Page**: Interactive seat selection with zoom controls

### Navigation Flow
```
Main App (Bottom Navigation)
├── Dashboard
├── Watch (Movies List) → Movie Detail → Date Selection → Seat Selection
├── Media Library
└── More
```

## 🎨 Design Highlights

- **Color Scheme**: Modern blue-based palette with purple accents
- **Typography**: Clean, readable fonts with proper hierarchy
- **Loading States**: Shimmer effects instead of spinners
- **Empty States**: Graceful handling of no data scenarios
- **Error Handling**: User-friendly error messages

## 🔧 Configuration Files

### API Constants
Location: `lib/core/constants/api_constants.dart`
- TMDb API base URLs
- Image URLs
- API token configuration

### App Colors
Location: `lib/core/constants/app_colors.dart`
- Centralized color definitions
- Dark mode ready

### Routes
Location: `lib/config/routes/app_routes.dart`
- Route definitions with typed navigation
- Shell routing for persistent bottom navigation
- Movie detail routes outside shell (no bottom nav)


## 🚢 Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```











