# Gopala Firmware (ESP32)

## Overview
Firmware for the ESP32-based cattle collar unit.

### Features to implement
- GPS location reading (NEO-6M)
- Sensor data: temperature (DS18B20), motion (MPU6050)
- Camera capture for AI detection (ESP32-CAM)
- Geofence checking
- Alert triggers: Buzzer + Vibration motor
- Data upload to Firebase via WiFi / GSM
- Solar power management

## Suggested Stack
- PlatformIO or Arduino IDE
- Libraries: TinyGPS++, OneWire, DallasTemperature, MPU6050, Firebase ESP Client, etc.

## Directory Structure (planned)
```
firmware/
├── src/
│   └── main.cpp
├── include/
├── lib/
└── platformio.ini
```

## Working Flow
1. Solar panel charges battery
2. Sensors & modules connected to ESP32
3. Data (location, temp, motion) sent to Firebase / mobile app
4. Alerts (buzzer + LED) on boundary breach / threat / abnormal activity
