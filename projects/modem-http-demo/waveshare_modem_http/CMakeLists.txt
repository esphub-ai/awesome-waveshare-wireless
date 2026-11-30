if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include("${CMAKE_CURRENT_LIST_DIR}/fetch.cmake")
endif()

idf_component_register(SRCS ${waveshare_modem_source} PRIV_REQUIRES esp_driver_uart)
