include(FetchContent)
FetchContent_Declare(lr1121_oled
    URL https://codeload.github.com/waveshareteam/esp32-s3-lr1121-oled-1.54/tar.gz/4bc5007b471ab6ac0b25645e049ddb42b2d5e757
    URL_HASH SHA256=d8b4ecb0d00bd46073fb64181ea357f771b3b9faf98ea7e1acc3172382d319c0
    SOURCE_SUBDIR upstream-only
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_MakeAvailable(lr1121_oled)

set(lr1121_demo "${lr1121_oled_SOURCE_DIR}/firmware/12_factory_demo")
include("${CMAKE_CURRENT_SOURCE_DIR}/waveshare_board.cmake")
waveshare_generate_board(
    "${lr1121_demo}/components/esp32_s3_lr1121_oled_1_54_support/boards/esp32_s3_lr1121_oled_1_54_xf")
waveshare_register_demo("${lr1121_demo}")
list(APPEND EXTRA_COMPONENT_DIRS "${lr1121_oled_SOURCE_DIR}/libraries/RadioLib")
