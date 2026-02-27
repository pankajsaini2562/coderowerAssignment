# new_assignment

# 🏃 Daily Health Tracker

A Flutter internship assignment project built using **GetX + MVC architecture**.

This application demonstrates Google Authentication, REST API integration, Lazy Loading, Graph visualization, Countdown Timer, Animations, and Clean folder structure.




---

## 📦 Packages Used

- get
- google_sign_in
- http
- fl_chart

---

## 🛠 Setup Instructions

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/daily-health-tracker.git
cd daily-health-tracker
flutter pub get



---

## 🚀 Features Implemented

### ✅ Google Sign-In
- Implemented using `google_sign_in`
- Displays user name, email, and profile photo on Dashboard

### ✅ MVC Architecture with GetX
- Proper separation of:
  - Models
  - Views
  - Controllers
  - Services
- GetX used for:
  - State Management
  - Routing
  - Dependency Injection

### ✅ REST API Integration
- API used: https://jsonplaceholder.typicode.com/posts
- Fetches activity logs dynamically

### ✅ Lazy Loading (Pagination)
- Infinite scroll implemented
- Loads more activities when reaching bottom

### ✅ Graph Screen
- Implemented using `fl_chart`
- Displays mock 7-day step data

### ✅ Countdown Timer
- 10-minute timer
- Live updating using GetX
- Reset functionality included

### ✅ Animations
- Fade-in effects
- Scale animation on buttons
- Smooth UI transitions

### ✅ Dark Mode (Bonus)
- Toggle theme using GetX

---



Google Sign-In is already configured for this project.

If you want to run this project on your own device:
- Make sure to use the same package name
- Add your SHA1 if building a new signed APK

## 🏗 Project Architecture

The project follows MVC architecture with GetX.

