# Smart Light Control using ESP32 and Flutter

## Overview

This project is an IoT-based Smart Light Control System developed using an ESP32 microcontroller and a Flutter mobile application. The system allows users to control a USB-powered light over Wi-Fi through a simple and responsive mobile interface.

## Features

- Control light using a Flutter mobile app
- ESP32 web server
- Wi-Fi communication
- Relay-based switching
- Real-time ON/OFF control
- ESP32 online status detection
- Simple and responsive UI

## Hardware Used

- ESP32 DevKit V1
- 5V Relay Module
- USB LED Light
- Breadboard
- Jumper Wires
- USB Power Supply

## Software Used

- Flutter
- Dart
- Arduino IDE
- ESP32 Board Package

## Project Structure


Smart-Light-ESP32-Flutter
-->esp32_code
-->flutter_app
-->images
-->docs
-->README.md

## Future Improvements

- Brightness Control
- Timer Scheduling
- Multiple Device Support
- MQTT Integration
- Voice Assistant Support

## Author

A.George Rex

## Configuration

Before running this project, update the following values.

### ESP32

Replace:

```cpp
const char* ssid = "YOUR_WIFI_NAME";
const char* password = "YOUR_WIFI_PASSWORD";
```

with your own Wi-Fi credentials.

### Flutter App

Replace:

```dart
const String esp32Ip = "YOUR_ESP32_IP";
```

with your ESP32 IP address.

Example:

```dart
const String esp32Ip = "192.168.29.99";
```