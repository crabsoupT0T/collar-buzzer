# Collar Buzzer (Gopala)

**Smart Virtual Fencing & Monitoring System for Cattle**

Team: The Ravana | Theme: Neuronix | Institution: Dayananda Sagar University (in association with Electroblitz)

## Problem Statement

Farmers lack a reliable system to create invisible grazing boundaries and monitor cow location, safety, and health in real time. There is also no automated alert system to detect boundary crossing, track activity, or protect cattle from threats like accidents, theft, and wild animal attacks.

## Proposed Solution: Gopala

Gopala is a smart GPS-enabled collar device that creates invisible grazing boundaries and enables real-time monitoring of cattle location, safety, and health.

It provides instant alerts when cows cross boundaries, tracks activity, and protects cattle from risks like accidents, theft, and wild animal attacks through intelligent sensing and notifications.

## System Architecture

- **Cattle Collar Unit**: GPS (NEO-6M), ESP32 microcontroller, Camera (ESP32-CAM), Buzzer & Alert, sensors (temperature, motion), Solar Power Unit
- **Cloud Hub**: Firebase database + AI Detection
- **Farmer Dashboard**: Mobile/Web app (Flutter/Android) with live track, alerts, boundaries via Google Maps API
- **Communication**: WiFi / GSM / LoRa

## Hardware

- ESP32 / IoT Microcontroller
- GPS Module (NEO-6M)
- Camera Module (ESP32-CAM)
- Buzzer & Alert System + Coreless ERM Micro Motor
- Solar Panel + Rechargeable Battery (3.7V)
- Sensors: DS18B20 Temperature, MPU6050 Motion
- SIM800L GSM / Wi-Fi

**Device Specs** (approx.):
- Weight: ~150 gm
- Dimensions: 95mm x 65mm x 28mm
- Material: ABS Plastic (Waterproof)
- Strap: Adjustable for cattle neck

## Software

- Cloud Database: Firebase
- GPS Mapping: Google Maps API
- Mobile App: Flutter / Android
- IoT Communication: WiFi / GSM / LoRa
- AI-based wild Animal Detection

## Key Features

- Virtual fencing with GPS geofencing
- Real-time location tracking
- Instant boundary breach alerts (buzzer + app notification)
- Activity and health monitoring (temperature, motion)
- AI detection for threats (wild animals)
- Solar-powered for field use
- Farmer dashboard for live monitoring and boundary management

## Feasibility

- Uses readily available IoT components
- Cost-effective (~₹2,699 per device)
- Solar + long battery life
- Works in low-network areas
- Scalable for mass use
- Easy for farmers via mobile app

## Impact

- Reduces cattle loss and accidents
- Protects farms from crop damage
- Saves farmers' time searching for cattle
- Improves livestock safety and monitoring
- Enables smart livestock management in rural areas

## Market Opportunity

- India: 193 million cattle → ~₹5,21,000 Crore potential
- Global: ~940 million cattle → ~₹25,00,000+ Crore
- Low-cost device makes it highly scalable

## Repository Structure

```
collar-buzzer/
├── hardware/          # Schematics, BOM, mechanical notes
├── firmware/          # ESP32 Arduino/PlatformIO code
├── app/               # Flutter farmer dashboard
├── cloud/             # Firebase rules, functions
├── docs/              # Project documentation & references
└── README.md
```

## References

1. D. L. M. Campbell et al., “How do grazing beef and dairy cattle respond to virtual fences? A review,” Journal of Animal Science, vol. 102, 2024.
2. Y. Zhao et al., “Technical note: Assessing GPS sensor accuracy using real-time kinematic device for livestock tracking,” Journal of Animal Science, vol. 102, 2024.
3. “Virtual fencing in remote boreal forests: Performance of commercially available GPS collars for free-ranging cattle,” Animal Biotelemetry, vol. 12, Art. no. 33, 2024.
4. F. Montalván et al., “Technologies and solutions for cattle tracking: A review of the state of the art,” Sensors, vol. 24, no. 19, Art. no. 6486, 2024.

---
*Project based on Team Ravana's presentation for VIDYUTSPANDA / Neuronix.*
