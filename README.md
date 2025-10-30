# Task Management App

A comprehensive Flutter application for managing tasks, expenses, salaries, and office operations with a beautiful Glass UI design.

## Features

### 🔐 Authentication Module
- Email/password authentication with form validation
- Session management using GetX reactive state
- Personalized greeting on dashboard

### ✅ Task Manager
- Add tasks with title, description, and priority levels
- Move tasks to "Today's Tasks" section
- Expandable task tiles with completion comments
- Filter tasks by status (All/Completed/Pending)
- Beautiful priority indicators and animations

### 💸 Expense Manager
- Add expenses with categories, amounts, and descriptions
- Filter expenses by category and date
- Pie chart visualization of expense breakdown
- Monthly and total expense summaries

### 💰 Salary Manager
- Add multiple income sources with different frequencies
- View monthly and yearly income projections
- Frequency-based income analysis
- Income source management

### 🏢 Office Management
- **Employee Management**: Add, edit, delete employee records
- **Leave Management**: Track and approve/reject employee leaves
- **Salary Tracking**: Monitor employee salaries and bonuses
- **Department Overview**: View department-wise employee distribution

### 📊 Dashboard
- Combined overview of all modules
- Beautiful animated cards and progress indicators
- Real-time statistics and summaries
- Gradient backgrounds with glassmorphism effects

## Design Features

- **Glass UI + Material 3 hybrid design**
- **Gradient backgrounds and blur effects**
- **Google Fonts (Poppins & Inter)**
- **Custom color scheme with primary (#4A90E2) and accent (#50E3C2) colors**
- **Responsive layout for all screen sizes**
- **Dark/Light theme switcher**
- **Smooth animations and transitions**

## Tech Stack

- **Flutter SDK** (latest)
- **GetX** (state management + routing)
- **GetStorage** (local data persistence)
- **Google Fonts**
- **FL Chart** (for data visualization)
- **Intl** (internationalization)

## Project Structure

```
lib/
├── controllers/           # GetX controllers for state management
│   ├── auth_controller.dart
│   ├── theme_controller.dart
│   ├── task_controller.dart
│   ├── expense_controller.dart
│   ├── salary_controller.dart
│   └── employee_controller.dart
├── models/               # Data models
│   ├── task_model.dart
│   ├── expense_model.dart
│   ├── salary_model.dart
│   └── employee_model.dart
├── views/                # UI screens
│   ├── auth/
│   ├── dashboard/
│   ├── tasks/
│   ├── expenses/
│   ├── office/
│   └── profile/
├── widgets/              # Reusable custom widgets
│   ├── glass_card.dart
│   ├── custom_button.dart
│   └── custom_text_field.dart
├── utils/                # Utilities and constants
│   └── app_colors.dart
└── main.dart            # App entry point
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.10.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd taskmanagement
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Demo Credentials
The app uses static authentication. You can login with any email and password (minimum 6 characters).

Example:
- Email: `demo@example.com`
- Password: `123456`

## Features Overview

### Authentication
- Form validation for email format and password length
- Persistent login sessions
- Personalized user greetings

### Task Management
- Create tasks with priority levels (Low/Medium/High)
- Move tasks to today's focus list
- Expandable task cards with completion tracking
- Comment system for task completion
- Filter and status management

### Expense Tracking
- Categorized expense management
- Visual pie chart representations
- Monthly expense summaries
- Category-based filtering

### Salary Management
- Multiple income source tracking
- Frequency-based calculations (weekly/monthly/yearly)
- Income projections and summaries

### Office Management
- Complete employee lifecycle management
- Leave request and approval system
- Department-wise organization
- Salary and expense tracking per employee

### Dashboard Analytics
- Real-time overview of all modules
- Progress tracking and statistics
- Beautiful data visualizations
- Quick action cards

## Customization

### Colors
Edit `lib/utils/app_colors.dart` to customize the app's color scheme.

### Fonts
The app uses Google Fonts (Poppins and Inter). You can change fonts in the theme configuration in `main.dart`.

### Storage
All data is stored locally using GetStorage. The app works completely offline with dummy data for demonstration.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please create an issue in the repository or contact the development team.

---

**Note**: This app uses static data for demonstration purposes. In a production environment, you would integrate with real backend services for authentication and data persistence.
