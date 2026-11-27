# System Architecture - Gopala

```
[Cattle Collar Unit]
  ├── GPS Location (NEO-6M)
  ├── ESP32 + Sensors (Temp, Motion)
  ├── Camera (ESP32-CAM)
  ├── Buzzer / Vibration
  └── Solar Power Unit
         │
         │ IoT Data Link (WiFi / GSM / LoRa)
         ▼
[Cloud Hub]
  ├── Firebase Database
  └── AI Detection (wild animals / anomalies)
         │
         ├── Alert Trigger → Buzzer
         └── Map Visualization
                │
                ▼
[Farmer Dashboard]
  └── Flutter/Android App
      ├── Live Track
      ├── Alerts
      └── Boundaries (Google Maps API)
```

## Data Flow
1. Collar collects GPS + sensor data
2. Sends to Firebase
3. Cloud checks geofence & runs AI detection
4. On alert condition → trigger buzzer + push notification to farmer app
5. Farmer views live map and manages boundaries
