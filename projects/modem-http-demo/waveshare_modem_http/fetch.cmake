include(FetchContent)

FetchContent_Declare(waveshare_modem_source
    URL https://files.waveshare.com/wiki/ESP32-S3-A-SIM7670X-4G-HAT/Demo/ESP32-S3-A-SIM7670X-4G-V2.zip
    URL_HASH SHA256=a7e618a1cf226129d20450f4d3ce02e04be0b585f776673f07298dde320cc97a
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --ignore-space-change --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_MakeAvailable(waveshare_modem_source)

set(waveshare_modem_source
    "${waveshare_modem_source_SOURCE_DIR}/ESP-IDF/ESP32-S3-XXX7670X-4G-HTTP/main/ESP32-S3-XXX7670X-4G-HTTP.c")
set_source_files_properties("${waveshare_modem_source}" PROPERTIES COMPILE_DEFINITIONS app_main=waveshare_modem_http_main)
