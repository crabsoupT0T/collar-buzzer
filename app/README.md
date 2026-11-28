# Gopala Farmer Dashboard (Flutter)

## Overview
Mobile application for farmers to:
- View live cattle locations on map
- Set / edit virtual boundaries
- Receive real-time alerts
- Monitor health and activity
- Manage multiple cattle

## Tech Stack
- Flutter
- Firebase (Auth, Firestore, Cloud Messaging) — integration ready
- Google Maps Flutter
- Provider for state management

## Current Status
Starter frontend with:
- Login screen
- Bottom navigation (Map, Alerts, Boundaries, Settings)
- Dashboard with cattle list + map placeholder
- Mock data (3 cattle, sample alerts)
- Cattle detail view

## Setup
```bash
cd app
flutter pub get
flutter run
```

## Next Steps
- Integrate Firebase Auth + Firestore
- Add real Google Maps with cattle markers
- Implement geofence drawing
- Connect to ESP32 collar data
- Push notifications

## Key Screens
1. Login / Registration
2. Dashboard — Map view with cattle markers
3. Boundary management
4. Alerts list
5. Individual cattle details
6. Settings
