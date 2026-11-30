# Waveshare ESP32-S3 4G HTTP Demo

This port runs the native `ESP32-S3-XXX7670X-4G-HTTP` ESP-IDF example from Waveshare's ESP32-S3-A-SIM7670X-4G-V2 ZIP. The modem sends GET and POST requests to Waveshare's sample endpoint. The ESP32-S3 prints the AT exchange and response bodies on its console. EspHub continues to use its saved Wi-Fi networks separately.

The APN defaults to the vendor's `ctnet`. For a different carrier, add `CONFIG_WAVESHARE_MODEM_APN="your.carrier.apn"` to this project's `sdkconfig.defaults` and rebuild. The APN is a build-time setting.

The ZIP contains no license for this ESP-IDF example. Its source remains in the vendor ZIP and is fetched and verified by the build.
