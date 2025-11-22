# Flutter Login & Device Scanner App

A Flutter application that provides secure authentication (Google & Facebook), WebView link viewing, device scanning (WiFi & Bluetooth), and state management using GetX. The app also uses Shared Preferences to store user data locally.

---

## ✨ Features

### 🔐 1. Authentication
The app supports:
- **Google Sign-In**
- **Facebook Login**

Authentication is implemented using **Firebase Authentication** with proper SHA-1/SHA-256 setup and Firebase configuration.

---

### 🌐 2. WebView Page
- Users can enter any URL.
- The URL is saved using **Shared Preferences** and restored automatically when the app is reopened.
- The URL is displayed inside a **WebView screen**.

---

### ⚙️ 3. State Management with GetX
The app uses **GetX (Controllers, Routing, Bindings)** to handle:
- Authentication flow
- Saving and loading URLs
- Page navigation
- Device scanning logic

---

### 📡 4. Device Scanning
The app provides:
- **Nearby WiFi networks scanning** using `network_info_plus`
- **Bluetooth device scanning** using `flutter_blue_plus`
- Displaying detected devices in a list or dropdown

---

## 🏗️ Project Structure

