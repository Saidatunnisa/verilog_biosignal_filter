# verilog_biosignal_f
# ESP32 + MPU6050 Wearable Motion & Alert Firmware

Real-time wearable motion monitoring firmware built and verified in **Wokwi** using an **ESP32** microcontroller, an **MPU6050** 6-axis IMU over **I2C**, and a 3-sample Moving Average DSP filter.

## Key Features
- **I2C Register-Level Acquisition:** Non-blocking 100 Hz (`millis()`) sampling from MPU6050 slave address `0x68` (power wake-up `0x6B`, accelerometer burst read from `0x3B`).
- **Digital Signal Processing:** 3-sample Moving Average filter on g-force magnitude (`raw / 16384.0`) to suppress brief motion spikes.
- **Fall / Impact Alert:** Triggers an alert LED on `GPIO 2` when filtered acceleration exceeds `1.80 g`, with live execution profiling via `micros()`.

## Virtual Wiring (Wokwi)
| MPU6050 / LED Pin | ESP32 Pin |
| :--- | :--- |
| `VCC` | `3V3` |
| `GND` | `GND` |
| `SDA` | `GPIO 21` |
| `SCL` | `GPIO 22` |
| Alert LED (`+` via 220Ω) | `GPIO 2` |

## Files
- `sketch.ino` — ESP32 firmware with I2C driver, Moving Average DSP, and alert logic
- `diagram.json` — Wokwi virtual circuit configuration
ilter
