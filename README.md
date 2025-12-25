# Assignment 2: Flutter Login Application

A modern Flutter login application that demonstrates authentication using the DummyJSON API and Dio HTTP client package.

## 📋 Assignment Requirements

- ✅ Use DummyJSON Authentication API: https://dummyjson.com/docs/auth#auth-login
- ✅ Use Dio package for HTTP requests
- ✅ Log in an existing user
- ✅ Handle success and failure results

## 🚀 Features

- **Modern UI Design** with gradient backgrounds and smooth animations
- **Form Validation** for username and password fields
- **Loading States** with visual feedback during API calls
- **Error Handling** with clear error messages for different failure scenarios
- **Success Navigation** to home screen after successful login
- **User Dashboard** displaying user information and JWT token
- **Token Management** with copy-to-clipboard functionality

## 📦 Dependencies

- **Flutter SDK**: ^3.10.4
- **dio**: ^5.4.0 - HTTP client for making API requests
- **cupertino_icons**: ^1.0.8 - iOS-style icons

## 🔧 Installation & Setup

1. **Clone or download this project**

2. **Navigate to project directory**
   ```bash
   cd assignment2
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🧪 Testing Credentials

According to DummyJSON documentation, use these test credentials:

- **Username**: `emilys`
- **Password**: `emilyspass`

> Note: The app pre-fills these credentials for easy testing!

## 📱 Application Flow

### 1. Login Screen
- Modern gradient background with smooth fade-in animation
- Username and password input fields with validation
- Password visibility toggle
- Loading indicator during login process
- Error messages displayed via SnackBar
- Demo credentials hint for easy testing

### 2. Success Scenario
- API returns user data and JWT token
- App navigates to Home Screen
- Displays success message
- Shows user information in organized cards

### 3. Failure Scenario
- Invalid credentials show error message
- Network errors are properly handled
- User stays on login screen
- Error displayed in red SnackBar with icon

### 4. Home Screen (Dashboard)
- Welcome message with success indicator
- User profile information:
  - Full name
  - Username
  - Email
  - User ID
- JWT access token with copy functionality
- Logout button to return to login screen

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point with theme configuration
├── models/
│   └── user_model.dart      # User data model with JSON serialization
├── services/
│   └── api_service.dart     # API service with Dio integration
└── screens/
    ├── login_screen.dart    # Login UI with form validation
    └── home_screen.dart     # Dashboard showing user info
```

## 🔑 Key Implementation Details

### API Service (api_service.dart)
- Singleton pattern for single Dio instance
- Comprehensive error handling:
  - 400: Invalid credentials
  - 401: Unauthorized
  - 404: User not found
  - 500: Server error
  - Timeout errors
  - Network connection errors
- Returns `UserModel` on success
- Throws exceptions with descriptive messages on failure

### Login Screen (login_screen.dart)
- Form validation for required fields
- Password strength validation (minimum 6 characters)
- Loading state management
- Error display via SnackBar
- Smooth animations on screen load
- Pre-filled demo credentials

### Home Screen (home_screen.dart)
- Success indicator
- Color-coded information cards
- Token display with copy functionality
- Logout functionality

## 🎨 Design Features

- **Material Design 3** with custom theme
- **Gradient backgrounds** for visual appeal
- **Card-based layouts** for organized information
- **Color-coded sections** for better UX
- **Smooth animations** and transitions
- **Responsive design** that works on different screen sizes

## 📝 API Response Handling

The app properly handles both success and failure responses:

**Success Response (200)**:
```json
{
  "id": 1,
  "username": "emilys",
  "email": "emily.johnson@x.dummyjson.com",
  "firstName": "Emily",
  "lastName": "Johnson",
  "gender": "female",
  "image": "https://dummyjson.com/icon/emilys/128",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Failure Response (400/401)**:
```json
{
  "message": "Invalid credentials"
}
```

## 🛠️ Error Handling

The application handles multiple error scenarios:

1. **Invalid Credentials**: Clear message shown to user
2. **Network Timeout**: Prompts user to check connection
3. **No Internet**: Informs about network unavailability
4. **Server Errors**: Generic error message for 500 errors
5. **Validation Errors**: Real-time form validation feedback

## ✅ Assignment Completion

- ✅ **API Integration**: Successfully integrated DummyJSON auth API
- ✅ **Dio Package**: Used for all HTTP requests with proper configuration
- ✅ **Login Existing User**: Implements login for existing users in DummyJSON
- ✅ **Success Handling**: Navigates to dashboard, displays user data
- ✅ **Failure Handling**: Shows error messages, stays on login screen
- ✅ **Extra Features**: Modern UI, animations, token management

## 📸 Screenshots

The application features:
- Clean, modern login interface
- Gradient backgrounds with smooth animations
- Professional dashboard with organized user information
- Clear success/error feedback

## 👨‍💻 Developer

Assignment 2 - Flutter Development Course

---

**Note**: This is an educational project for demonstrating Flutter authentication with REST APIs using the Dio package.
