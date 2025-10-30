# Task Management App - Setup Guide

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.10.0 or higher
- Dart SDK 3.0.0 or higher
- Android Studio or VS Code
- Android device/emulator or Chrome browser

### Installation Steps

1. **Navigate to project directory**
   ```bash
   cd /Users/rampareek/Desktop/flutter/taskmanagement
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android
   flutter run
   
   # For Web (Chrome)
   flutter run -d chrome
   
   # For macOS (if Xcode is installed)
   flutter run -d macos
   ```

## 🔐 Demo Login

The app uses static authentication for demonstration:

- **Email**: Any valid email format (e.g., `demo@example.com`)
- **Password**: Minimum 6 characters (e.g., `123456`)

## 📱 App Features

### 1. Authentication
- ✅ Email/password validation
- ✅ Session persistence
- ✅ Personalized greetings

### 2. Task Management
- ✅ Add tasks with priority levels
- ✅ Move tasks to "Today's Tasks"
- ✅ Expandable task cards
- ✅ Comment system
- ✅ Filter by status

### 3. Expense Management
- ✅ Add categorized expenses
- ✅ Pie chart visualization
- ✅ Monthly summaries
- ✅ Category filtering

### 4. Salary Management
- ✅ Multiple income sources
- ✅ Frequency-based calculations
- ✅ Income projections

### 5. Office Management
- ✅ Employee management
- ✅ Leave tracking
- ✅ Department overview
- ✅ Salary tracking

### 6. Dashboard
- ✅ Real-time overview
- ✅ Beautiful analytics
- ✅ Progress tracking

## 🎨 Design Features

- **Glass UI Design**: Modern glassmorphism effects
- **Material 3**: Latest Material Design components
- **Google Fonts**: Poppins and Inter fonts
- **Dark/Light Theme**: Toggle between themes
- **Responsive Layout**: Works on all screen sizes
- **Smooth Animations**: GetX-powered transitions

## 🛠️ Tech Stack

- **Flutter**: Cross-platform framework
- **GetX**: State management and routing
- **GetStorage**: Local data persistence
- **FL Chart**: Data visualization
- **Google Fonts**: Typography
- **Intl**: Date formatting

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── controllers/              # State management
│   ├── auth_controller.dart
│   ├── theme_controller.dart
│   ├── task_controller.dart
│   ├── expense_controller.dart
│   ├── salary_controller.dart
│   └── employee_controller.dart
├── models/                   # Data models
│   ├── task_model.dart
│   ├── expense_model.dart
│   ├── salary_model.dart
│   └── employee_model.dart
├── views/                    # UI screens
│   ├── auth/
│   ├── dashboard/
│   ├── tasks/
│   ├── expenses/
│   ├── office/
│   └── profile/
├── widgets/                  # Reusable components
│   ├── glass_card.dart
│   ├── custom_button.dart
│   └── custom_text_field.dart
└── utils/                    # Utilities
    └── app_colors.dart
```

## 🎯 Navigation

The app uses a bottom navigation bar with 5 tabs:

1. **Dashboard** - Overview and analytics
2. **Tasks** - Task management
3. **Expenses** - Expense tracking
4. **Office** - Employee and office management
5. **Profile** - User settings and app info

## 💾 Data Storage

- **Local Storage**: GetStorage for offline functionality
- **Dummy Data**: Pre-loaded sample data for demonstration
- **Session Management**: Persistent login sessions

## 🎨 Customization

### Colors
Edit `lib/utils/app_colors.dart`:
```dart
static const Color primary = Color(0xFF4A90E2);
static const Color accent = Color(0xFF50E3C2);
```

### Fonts
Modify in `lib/main.dart`:
```dart
textTheme: GoogleFonts.poppinsTextTheme(),
```

## 🐛 Troubleshooting

### Common Issues

1. **Dependencies not found**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Build errors**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

3. **Hot reload not working**
   - Press `r` in terminal for hot reload
   - Press `R` for hot restart

### Platform-Specific Issues

**Android:**
- Ensure Android SDK is installed
- Check device/emulator is connected: `flutter devices`

**Web:**
- Use Chrome browser: `flutter run -d chrome`
- Enable web support: `flutter config --enable-web`

**macOS:**
- Install Xcode from App Store
- Run: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`

## 📞 Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Flutter documentation: https://flutter.dev/docs
3. Check GetX documentation: https://pub.dev/packages/get

## 🚀 Next Steps

1. **Run the app** and explore all features
2. **Customize colors** and themes to match your brand
3. **Add real backend** integration for production use
4. **Implement push notifications** for task reminders
5. **Add data export** functionality

---

**Happy Coding! 🎉**
