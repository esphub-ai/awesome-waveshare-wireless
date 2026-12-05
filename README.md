# awesome-waveshare-wireless

EspHub projects and firmware examples for the **Waveshare ESP32-S3 4G and LoRa** series (`waveshare/esp32-s3-a7670e-4g`, `waveshare/esp32-s3-sim7670g-4g`, `waveshare/esp32-s3-lr1121-epaper-2-9`, `waveshare/esp32-s3-lr1121-oled-1-54`).

## On EspHub

[EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex, and Cursor MCP tools to build, wirelessly OTA-flash, roll back, and remotely access ESP32 boards. The projects in this repository are published to the EspHub catalog and can be installed over the air.

- **Board pages:** [Waveshare ESP32-S3-A7670E-4G](https://esphub.ai/boards/waveshare/esp32-s3-a7670e-4g) · [Waveshare ESP32-S3-SIM7670G-4G](https://esphub.ai/boards/waveshare/esp32-s3-sim7670g-4g) · [Waveshare ESP32-S3-LR1121-ePaper-2.9](https://esphub.ai/boards/waveshare/esp32-s3-lr1121-epaper-2-9) · [Waveshare ESP32-S3-LR1121-OLED-1.54](https://esphub.ai/boards/waveshare/esp32-s3-lr1121-oled-1-54)
- **Project pages:** [LR1121 ePaper 2.9 Comprehensive Demo](https://esphub.ai/projects/lr1121-epaper-2-9-comprehensive-demo) · [LR1121 OLED 1.54 Factory Demo](https://esphub.ai/projects/lr1121-oled-1-54-factory-demo) · [Waveshare ESP32-S3 4G HTTP Demo](https://esphub.ai/projects/waveshare-esp32-s3-4g-http-demo)
- **Compare:** [ESP32-S3 boards with display](https://esphub.ai/boards/best/esp32-s3-display) · [ESP32 boards for voice & AI assistants](https://esphub.ai/boards/best/esp32-voice-ai) · [ESP32 e-paper boards](https://esphub.ai/boards/best/esp32-epaper) · [ESP32 camera boards](https://esphub.ai/boards/best/esp32-camera)
- **Browse:** [All Waveshare boards](https://esphub.ai/boards/waveshare) · [All ESP32 boards](https://esphub.ai/boards) · [All projects](https://esphub.ai/projects)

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
| `lr1121-epaper-2-9-comprehensive-demo` | LR1121 ePaper 2.9 Comprehensive Demo | `waveshare/esp32-s3-lr1121-epaper-2-9` | `5aa7228f-fab9-4bf5-8e51-75c96d07bf4f` |
| `lr1121-oled-1-54-factory-demo` | LR1121 OLED 1.54 Factory Demo | `waveshare/esp32-s3-lr1121-oled-1-54` | `ca9cf025-e646-4abe-b279-3cbe3264fd73` |
| `modem-http-demo` | Waveshare ESP32-S3 4G HTTP Demo | `waveshare/esp32-s3-a7670e-4g`, `waveshare/esp32-s3-sim7670g-4g` | `4654a83d-11d7-43d8-a4d7-5717ee5387fc` |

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
