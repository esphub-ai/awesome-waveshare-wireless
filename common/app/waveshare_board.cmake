include(FetchContent)

# Use the same Board Manager version for code generation and the IDF component.
FetchContent_Declare(waveshare_board_generator
    URL https://components-file.espressif.com/components/espressif/esp_board_manager/0.7.4/espressif__esp_board_manager-v0.7.4.zip
    SOURCE_SUBDIR generator-only
    URL_HASH SHA256=5d8d275120bd7bf9fa32d1bdcb15867d51df71d9551a593a4a27893dcae531c9)
FetchContent_MakeAvailable(waveshare_board_generator)

function(waveshare_generate_board profile)
    set(generated "${CMAKE_CURRENT_SOURCE_DIR}/components/gen_bmgr_codes")
    if(NOT EXISTS "${generated}/board_manager.defaults")
        execute_process(COMMAND python
            "${waveshare_board_generator_SOURCE_DIR}/gen_bmgr_config_codes.py"
            --project-dir "${CMAKE_CURRENT_SOURCE_DIR}" --board "${profile}"
            RESULT_VARIABLE result)
        if(NOT result EQUAL 0 OR NOT EXISTS "${generated}/board_manager.defaults")
            message(FATAL_ERROR "Failed to generate Waveshare Board Manager component")
        endif()

        # The selected board profile has only YAML. The generator adds its
        # directory to the source and include paths even with no C sources.
        file(RELATIVE_PATH profile_dir "${generated}" "${profile}")
        file(READ "${generated}/CMakeLists.txt" registration)
        string(REPLACE " \"${profile_dir}\"" "" registration "${registration}")
        file(WRITE "${generated}/CMakeLists.txt" "${registration}")
    endif()
    if(NOT SDKCONFIG_DEFAULTS)
        set(SDKCONFIG_DEFAULTS sdkconfig.defaults)
    endif()
    list(APPEND SDKCONFIG_DEFAULTS "${generated}/board_manager.defaults")
    set(SDKCONFIG_DEFAULTS "${SDKCONFIG_DEFAULTS}" PARENT_SCOPE)
endfunction()

function(waveshare_register_demo source)
    # Keep the EspHub wrapper in main while compiling the vendor application's
    # own component registration, manifest and source files as-is.
    set(demo_component "${CMAKE_BINARY_DIR}/waveshare_demo")
    if(NOT IS_SYMLINK "${demo_component}")
        file(CREATE_LINK "${source}/main" "${demo_component}" SYMBOLIC)
    endif()
    list(APPEND EXTRA_COMPONENT_DIRS "${demo_component}" "${source}/components")
    set(EXTRA_COMPONENT_DIRS "${EXTRA_COMPONENT_DIRS}" PARENT_SCOPE)
endfunction()
