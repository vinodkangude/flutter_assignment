# Flutter Assignment

## Project Overview
This is a Flutter-based Attendance Management Application using Firebase Authentication and Firestore.

---

##  Features
- SplashScreen
- User Registration & Login (Email/Password & Google Sign-In)
- Dashboard
- Mark Daily Attendance
- Task Tracking
   - Add Task
   - Update Task Status
   - Delete Task
- Leave Request System
   - Apply leave
   - check leave status
- Profile 
   - Logout
- Firestore Database Integration
- Clean UI Design

---

##  Tech Stack
- Flutter
- Firebase Authentication
- Cloud Firestore
- Firebase Core

---

##  Setup Instructions

1. Clone the repository:
   git clone https://github.com/vinodkangude/flutter_assignment.git

2. Open project in VS Code

3. Run:
   flutter pub get

4. Add your firebase configuration file:
   - google-services.json (Android)

5. Run the app:
   flutter run

---

##  Screenshots

![splashScreen page](screenshots/splashscreen.png)
![login page](screenshots/login.png)
![dashboard page](screenshots/dashboard.png)
![attendance page](screenshots/attendance.png)
![task page](screenshots/task.png)
![leave page](screenshots/leave.png)
![profile page](screenshots/profile.png)
![applyTask page](screenshots/applyleave.png)
![addTask page](screenshots/addtask.png)

## Firebase
- Authentication
   Email/password(signin with google)
- Firestore database
   userdata
    - userid
       - attendance
       - leave
       - tasks 

##  APK File
APK is included in submission.
build\app\outputs\flutter-apk\app-release.apk