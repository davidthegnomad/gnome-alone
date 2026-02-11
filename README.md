# Gnome Alone 🌲🧌

**The Ultimate Offline Outdoor Companion.**

Gnome Alone is a privacy-focused, offline-first mobile application designed for hikers, campers, and adventurers who venture off the beaten path where cell signal is non-existent.

## 🧭 Features

*   **Wayfinder**: A high-fidelity GPS and compass tool that lets you mark your "Home" spot (trailhead, camp, or car) and guides you back using real-time bearing and distance tracking.
*   **Guardian**: A "Dead Man's Switch" safety timer. Set your expected return time; if you don't check in by the deadline, the app provides critical alert information (designed for use with satellite messengers or pre-arranged safety plans).
*   **The Vault**: Secure, offline storage for critical documents like hunting licenses, park permits, and emergency IDs. Files are encrypted and stored locally on your device.
*   **Medic**: A comprehensive, offline first-aid guide with specialized instructions for both **Human** and **K9** companions. Covers wounds, heat stroke, snake bites, and more.
*   **Chronicler**: Automatically record your path and pin "Memories" (notes and photos) to specific GPS coordinates during your adventure.

## 🎨 Design Philosophy

Gnome Alone features a "Forest Fantasy" aesthetic, utilizing a rich palette of Moss Green, Earth Brown, and Gold Accents to provide a premium, immersive experience that feels at home in the wilderness.

## 🛠️ Tech Stack

*   **Framework**: [Flutter](https://flutter.dev)
*   **Database**: SQLite (`sqflite`) for offline persistence.
*   **Sensors**: Integrated GPS (`geolocator`) and Magnetic Field sensors (`flutter_compass`).
*   **Theming**: Custom design system built with Vanilla Flutter.

## 🚀 Getting Started

1.  **Clone the repo**:
    ```bash
    git clone https://github.com/[your-username]/gnome-alone.git
    ```
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run the app**:
    ```bash
    flutter run
    ```

## ⚠️ Safety Disclaimer

This app is a tool to assist in navigation and safety but should **never** replace primary wilderness survival gear (physical maps, analog compasses, and satellite communicators). Always tell someone your plan before heading into the wild.

---
*Created with ❤️ for the Gnomad community.*
