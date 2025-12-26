# 🎧 Podkes App 🚀

## Overview
Podkes App is a Flutter-based mobile podcast streaming application designed to provide an immersive and engaging podcast listening experience(GUI only). The app features a modern dark theme, smooth navigation, and advanced UI components including shimmer loading effects and image editing functionality.

## Design Prototype
The application follows a modern dark design approach with a purple accent theme and user-friendly components. It includes interactive widgets, smooth transitions, responsive layouts, and enhanced loading states, ensuring an engaging podcast streaming experience.

## Output
App Interface:

https://github.com/user-attachments/assets/a2bea085-ddd9-4581-956f-2504fce6f667



## Features ✨
- 🎵 **BottomNavigationBar**: Seamless app navigation with three main tabs - **Discover**, **Library**, and **Profile** with active tab highlighting
- ✨ **Shimmer Effect**: Beautiful loading animations while fetching podcast thumbnails and user data for enhanced perceived performance
- 🖼️ **Image Editing**: Advanced cover/avatar editing capabilities
- 🗨️ **Dialogs and Sheets**: Interactive AlertDialog for logout confirmation and other user interactions
- 🎨 **Splash Screen**: Elegant dark-themed splash screen with Podkes branding and smooth transitions
- 🔍 **Podcast Discovery**: Comprehensive explore screen for discovering new podcasts and content (GUI only)
- 📚 **Library Management**: Personal library for managing saved and favorite podcasts (GUI only)
- 👤 **Profile Management**: User profile with avatar editing and personal settings
- 🎵 **Now Playing Screen**: Dedicated audio playback interface with waveform visualization (GUI only)
- 🌙 **Dark Theme**: Modern dark UI optimized for podcast listening experiences
- 📱 **Responsive Design**: Optimized for various screen sizes with material components

## Tech Stack 🛠️
- Flutter framework for cross-platform mobile development
- Dart programming language
- Material Design components with custom dark theming
- Provider state management for app-wide state handling
- Asset management for images and branding
- Custom widgets for modular design
- Advanced navigation and routing system

## External Packages Used 📦
- `cupertino_icons: ^1.0.8` - iOS-style icons for enhanced UI
- `shimmer: ^3.0.0` - Beautiful shimmer loading effects
- `image_picker: ^1.2.0` - Image selection from gallery/camera
- `cached_network_image: ^3.4.1` - Optimized network image loading and caching
- `provider: ^6.1.5+1` - State management solution
- `smooth_page_indicator: ^1.2.1` - Smooth page transition indicators

## Internal Components Used 📦
- `flutter/material.dart` - For Material Design components
- `flutter/services.dart` - For system UI customization
- Custom screens:
  - **ExploreScreen**: Podcast discovery and browsing (GUI only)
  - **LibraryScreen**: Personal podcast library management (GUI only)
  - **ProfileScreen**: User profile and settings
  - **NowPlayingScreen**: Audio playback interface (GUI only)
  - **SplashScreen**: App launch screen with branding

## Installation 🚀
1. Make sure you have Flutter SDK installed on your system. Check using `flutter --version` in your Terminal/CMD. If not installed, follow the instructions at https://flutter.dev/docs/get-started/install
2. Clone this repository:
```bash
git clone https://github.com/Camp-management/podkes-app-Mohammed01py.git
```
3. Navigate to the project directory:
```bash
cd podkes-app-Mohammed01py
```
4. Get dependencies:
```bash
flutter pub get
```
5. Run the application:
```bash
flutter run
```

## Folder Structure 📂
```
podkes_app/
├── lib/
│   ├── main.dart                    # Application entry point
│   └── home/
│       └── screen/                  # App screens
│           ├── splash_screen.dart          # App launch screen
│           ├── home_screen.dart           # Main navigation container
│           ├── explore_screen.dart        # Podcast discovery
│           ├── library_screen.dart        # Personal library
│           ├── profile_screen.dart        # User profile
│           └── now_playing_screen.dart    # Audio playback
├── assets/images/                   # Images and branding assets
│   ├── avatar_girl.png             # Default female avatar
│   ├── playlist_1.jpg              # Playlist thumbnail
│   ├── podcast_cover_1.png         # Podcast cover art
│   ├── podcast_logo.png            # App logo
│   ├── recent_1.png                # Recent episode thumbnail
│   ├── trending_1.png              # Trending content thumbnail
│   └── [additional image assets]   # More visual content
├── pubspec.yaml                    # Project dependencies
└── README.md                       # This file
```

## How It Works 🔍
Podkes App provides a comprehensive (GUI only) podcast streaming platform with the following key functionalities:

- **Splash Screen**: Users are welcomed with an elegant dark-themed splash screen featuring the Podkes branding with smooth animations.
- **Bottom Navigation**: Three-tab navigation system (Discover, Library, Profile) with highlighted active states and smooth transitions.
- **Podcast Discovery**: Explore screen with trending podcasts, categories, and search functionality enhanced with shimmer loading effects.
- **Library Management**: Personal collection of saved podcasts, playlists, and listening history with organized categories.
- **Profile System**: User profile management with avatar editing capabilities.
- **Audio Playback**: Dedicated now playing screen with waveform visualization (GUI only) and comprehensive playback controls (GUI only).
- **Loading States**: Advanced shimmer effects during data fetching for improved user experience and perceived performance.
- **Interactive Dialogs**: Alert dialogs for user confirmations like logout with material design principles.

The app uses Flutter's widget system combined with Provider for state management to create responsive and visually appealing user interfaces optimized for podcast streaming experiences.

## Key Features Implemented ✅
As per project requirements, the following features have been successfully implemented:

1️⃣ **BottomNavigationBar** - Complete navigation system with three tabs (Discover, Library, Profile) and active tab highlighting with custom styling and smooth transitions.

2️⃣ **Shimmer Effect** - Advanced loading animations implemented throughout the app while fetching podcast thumbnails and user data, significantly improving perceived performance and user experience.

3️⃣ **Image Editing for Cover/Avatar** - Comprehensive image editing functionality allowing users to pick images from gallery/camera.

4️⃣ **Dialogs and Sheets** - Interactive AlertDialog implementations for user confirmations, particularly for logout functionality, following material design guidelines.

## Usage Examples 🎵
- Launch the app and experience the smooth dark-themed splash screen
- Navigate between Discover, Library, and Profile tabs using the bottom navigation
- Experience shimmer loading effects while content loads
- Edit profile avatar using the built-in image picker
- Interact with confirmation dialogs for important actions

## Design Reference 🎨
The UI design follows modern podcast app conventions with:
- Dark theme optimized for extended listening sessions
- Purple accent colors for brand consistency
- Smooth animations and transitions
- Material Design principles with custom dark theming
- Intuitive user experience patterns for audio content (GUI only)

## Contributing 🤝
Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit a pull request.

## Project Requirements ✅
This project successfully implements:
- ✅ Modern podcast streaming interface with dark theme
- ✅ Advanced bottom navigation with three main sections
- ✅ Shimmer loading effects for enhanced UX
- ✅ Image editing capabilities for avatar
- ✅ Interactive dialogs and confirmation systems
- ✅ Smooth navigation and state management
- ✅ Clean code architecture with proper separation
- ✅ Comprehensive documentation with visual examples