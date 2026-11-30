# awesome-waveshare-wireless

EspHub projects and firmware examples for the **Waveshare ESP32-S3 4G and LoRa** series (`waveshare/esp32-s3-a7670e-4g`, `waveshare/esp32-s3-sim7670g-4g`, `waveshare/esp32-s3-lr1121-epaper-2-9`, `waveshare/esp32-s3-lr1121-oled-1-54`).

## Supported Boards

| Board ID | Model | SoC | Flash | PSRAM |
|---|---|---|---|---|
| `waveshare/esp32-s3-a7670e-4g` | Waveshare ESP32-S3-A7670E-4G | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-sim7670g-4g` | Waveshare ESP32-S3-SIM7670G-4G | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-lr1121-epaper-2-9` | Waveshare ESP32-S3-LR1121-ePaper-2.9 | `esp32s3` | 16 MB (Quad) | Octal |
| `waveshare/esp32-s3-lr1121-oled-1-54` | Waveshare ESP32-S3-LR1121-OLED-1.54 | `esp32s3` | 16 MB (Quad) | Octal |

## Projects

| Slug | Name | Boards | EspHub Project ID |
|---|---|---|---|
| `hello-oled` | ESP32-S3-LR1121-OLED-1.54 Hello OLED | `waveshare/esp32-s3-lr1121-oled-1-54` | `54417da1-9ac9-40f1-a19f-be482894a267` |
| `lr1121-epaper-2-9-rgb-blink` | ESP32-S3-LR1121-ePaper-2.9 RGB Blink | `waveshare/esp32-s3-lr1121-epaper-2-9` | `97d01071-4761-45b9-b186-48e412382908` |
| `rgb-blink` | ESP32-S3-4G RGB Blink | `waveshare/esp32-s3-a7670e-4g`, `waveshare/esp32-s3-sim7670g-4g` | `62cdd60f-8366-4520-bccd-2e1ae444a7a8` |

## Local Validation & Build

```bash
npm run validate
npm test
python3 scripts/build.py --all --out dist
```

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `waveshare/esp32-s3-lr1121-epaper-2-9` | KEY |
| `waveshare/esp32-s3-lr1121-oled-1-54` | MENU |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
