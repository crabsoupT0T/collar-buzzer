# ESP32 Power Optimization for Gopala Cattle Collar

Power optimization is critical for a solar + battery powered field device that must run for weeks/months with minimal maintenance.

## Power Modes (ESP32 chip typical values)

| Mode | Current (approx) | What stays on | Use case for collar |
|------|------------------|---------------|---------------------|
| Active (WiFi TX) | 180–240 mA | Everything | Short data upload bursts |
| Active (WiFi RX) | 95–100 mA | Everything | Receiving |
| Modem Sleep | 20–68 mA | CPU, radio off | Between TX |
| Light Sleep | ~0.8 mA | RAM + RTC | Fast wake, keep state |
| **Deep Sleep** | **~10 µA** | RTC timer + memory only | Main idle state |
| Deep Sleep + ULP | ~100–150 µA | RTC + ULP coprocessor | Periodic sensor polling |
| Hibernation | ~5 µA | RTC timer only | Maximum savings |

**Important**: These are chip-level figures. Development boards often draw 5–15 mA in deep sleep due to the LDO regulator (AMS1117 ~5 mA), USB-UART chip, and power LED. For production collars, use a bare module + low-quiescent regulator (e.g. HT7333, MCP1700) or power-gating.

## Recommended Strategy for Gopala

### 1. Aggressive Deep Sleep Duty Cycling
- Wake every 5–15 minutes (configurable).
- On wake:
  1. Power on GPS (if needed) → get fix (or use last known).
  2. Read sensors (temp, motion).
  3. Check geofence / run simple AI logic.
  4. Connect radio only if data needs upload or alert.
  5. Transmit, then immediately disconnect.
  6. Power down peripherals.
  7. Enter deep sleep.
- Target awake time: < 5–10 seconds per cycle.

### 2. Peripheral Power Gating
Use GPIO-controlled MOSFETs or LDO enable pins to cut power to:
- GPS (NEO-6M draws significant current when on)
- ESP32-CAM (camera is power-hungry — only enable on suspected threat)
- GSM module (very high current — prefer LoRa or WiFi if possible)
- Sensors when not sampling

### 3. Radio Choice & Optimization
- **Prefer LoRa** over GSM for rural/low-power (LoRa TX ~40–120 mA vs GSM 500–2000 mA).
- If using WiFi:
  - Static IP + saved BSSID/channel (store in RTC memory) to skip scanning.
  - Short connection timeout.
  - Batch data (send every N cycles unless alert).
- ESP-NOW for local gateway if farm has a base station.

### 4. GPS Duty Cycling
- NEO-6M is not ultra-low-power. Power it only when a fresh fix is needed.
- Use last known position for most cycles; force GPS fix less frequently or on motion detection.
- Consider hot-start techniques or external RTC for faster lock.

### 5. Camera / AI
- Keep camera powered off by default.
- Only activate on motion trigger or scheduled check for wild animal detection.
- Process locally if possible, or send compressed image only on positive detection.

### 6. Solar + Battery Design
- 3.7V Li-ion/LiPo + TP4056 (or better) charging circuit.
- Solar panel sized for local insolation (e.g. 1W panel can sustain the collar with good duty cycling in many regions).
- Battery capacity 1000–2000 mAh typical for multi-day autonomy without sun.
- Monitor battery voltage and reduce update rate when low.

## Practical Tips

1. **Measure real current** — Use a multimeter in series or power analyzer (Otii, Joulescope). Dev board ≠ production module.
2. **Remove leaks**: Disable power LED, use low-Iq regulator, isolate unused pins (pull-ups/downs).
3. **Store state in RTC memory** (`RTC_DATA_ATTR`) so deep sleep wake doesn’t lose last position, WiFi credentials, etc.
4. **ULP coprocessor**: Use for continuous low-power motion/temp monitoring and wake main cores only on threshold.
5. **CPU frequency**: Drop to 80 MHz when possible (modem sleep).
6. **Timeouts**: Always have connection timeouts so the device doesn’t stay awake forever if network is down.

## Example Duty Cycle Estimate

Assume:
- Wake 8 s @ 120 mA average
- Sleep 592 s @ 20 µA (optimized board)
- Cycle = 10 minutes

Average current ≈ (120 × 8 + 0.02 × 592) / 600 ≈ **1.62 mA**

With 2000 mAh battery → ~50 days theoretical (before solar contribution and efficiency factors). With solar, effectively continuous operation is realistic.

## References & Further Reading
- Espressif ESP32 datasheet (power modes tables)
- Deep sleep + ULP examples in ESP-IDF / Arduino
- Livestock collar projects using ESP32 + GPS + LoRa

---
*Add this guide to the firmware implementation plan. Measure on your actual hardware early.*
