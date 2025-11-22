# Flutter Login & Device Scanner App

A Flutter application that provides secure authentication (Google & Facebook), WebView link viewing, device scanning (WiFi & Bluetooth), and state management using GetX. The app also uses Shared Preferences to store data locally.

---

### 📸 Screenshots

<div style="display: flex; justify-content: center; gap: 10px;">
  <img src="https://github.com/user-attachments/assets/5ad49bf7-92bb-4027-bb4f-51120f75d74d" alt="login" width="250" />
  <img src="https://github.com/user-attachments/assets/cdbc87a9-ca62-41c6-ad99-b0a342796878" alt="settings" width="250" />
    <img src="https://github.com/user-attachments/assets/357976bc-f06d-4468-a251-48f663d62c1f" alt="s" width="250" />

</div>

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
- Saving and loading URLs  
- Page navigation  

---

### 📡 4. Device Scanning
The app provides:
- **Nearby WiFi networks scanning** using `network_info_plus`
- **Bluetooth device scanning** using `flutter_blue_plus`

---
