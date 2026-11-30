include(FetchContent)
FetchContent_Declare(lr1121_epaper
    URL https://codeload.github.com/waveshareteam/ESP32-S3-LR1121-ePaper-2.9/tar.gz/9e8ce96f332d49f63adfca2fa2273aa7cda0c073
    SOURCE_SUBDIR upstream-only
    URL_HASH SHA256=608bb9bb9cd6e2f4d8f830322d8685d1590fdb23f4bec3f811ddf293d1d102d9
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_Declare(waveshare_board_profiles
    URL https://components-file.espressif.com/components/waveshare/waveshare_boards/0.1.3/waveshare__waveshare_boards-v0.1.3.zip
    URL_HASH SHA256=03b1ae18a02d661997e280cf79fa6035830232dee26cc47d9ed0675bb958eca0
    SOURCE_SUBDIR profiles-only)
FetchContent_MakeAvailable(lr1121_epaper waveshare_board_profiles)

set(lr1121_demo "${lr1121_epaper_SOURCE_DIR}/examples/esp-idf/09_comprehensive_demo")
include("${CMAKE_CURRENT_SOURCE_DIR}/waveshare_board.cmake")
waveshare_generate_board("${waveshare_board_profiles_SOURCE_DIR}/boards/esp32_s3_lr1121_epaper_2_9")
waveshare_register_demo("${lr1121_demo}")
