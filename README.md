# Nooty - Smart Reminder App

A beautiful and intelligent reminder app built with Flutter that helps you manage your daily tasks with AI-powered suggestions.

## Features

### 🎯 Core Features
- **Smart Categories**: Water, Medicine, Work, Physical Things, Study, and Events
- **Flexible Scheduling**: Set reminders for specific days of the week
- **Local Notifications**: Reliable offline notifications
- **Multi-language Support**: English and Arabic (RTL supported)
- **Theme Support**: Light, Dark, and System themes

### 🧠 AI Features
- **Smart Suggestions**: AI analyzes your behavior and suggests optimal times
- **Usage Patterns**: Learn from your completion history
- **Category-specific Tips**: Personalized advice for each reminder type

### 📊 Statistics
- **Overview Cards**: Total reminders and daily completion stats
- **Category Distribution**: Visual pie chart of your reminder categories
- **Weekly Progress**: Line chart showing your completion trends

### 🎨 Design
- **Material 3 Design**: Modern and beautiful UI
- **Smooth Animations**: Delightful user experience
- **Responsive Layout**: Works great on all screen sizes

## Technical Stack

- **Framework**: Flutter 3.x
- **State Management**: Riverpod
- **Local Database**: Hive
- **Notifications**: flutter_local_notifications
- **Localization**: easy_localization
- **Charts**: fl_chart
- **Architecture**: Clean Architecture with Provider pattern

## Getting Started

### Prerequisites
- Flutter SDK (3.8.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd nooty
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters:
```bash
flutter packages pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   └── reminder.dart         # Reminder model with Hive annotations
├── services/                 # Business logic services
│   ├── storage_service.dart  # Local storage with Hive
│   ├── notification_service.dart # Local notifications
│   └── ai_service.dart       # AI suggestions logic
├── providers/                # State management
│   ├── reminder_provider.dart # Reminder state management
│   └── theme_provider.dart   # Theme state management
└── screens/                  # UI screens
    ├── main_screen.dart      # Bottom navigation
    ├── home_screen.dart      # Main reminder list
    ├── add_reminder_screen.dart # Add/edit reminders
    ├── statistics_screen.dart # Charts and stats
    └── settings_screen.dart  # App settings
```

## Key Features Implementation

### Smart AI Suggestions
The app includes a local AI service that:
- Analyzes user behavior patterns
- Suggests optimal reminder times based on completion history
- Provides category-specific tips and recommendations
- Works completely offline

### Notification System
- Uses `flutter_local_notifications` for reliable local notifications
- Supports recurring notifications for selected days
- Handles timezone changes automatically
- Works even when the app is closed

### Data Persistence
- All data stored locally using Hive database
- No internet connection required
- Fast and efficient data access
- Automatic data migration support

## Customization

### Adding New Categories
1. Add new category to `ReminderCategory` enum in `models/reminder.dart`
2. Update the emoji and name extensions
3. Add translations to language files
4. Update AI suggestions in `services/ai_service.dart`

### Theming
The app uses Material 3 theming. Customize colors in `providers/theme_provider.dart`:
- Light theme colors
- Dark theme colors
- Component-specific styling

### Localization
Add new languages by:
1. Creating new JSON file in `assets/translations/`
2. Adding locale to `supportedLocales` in `main.dart`
3. Updating language selection in settings

## Building for Production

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

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the GitHub repository.

---

Made with ❤️ using Flutter