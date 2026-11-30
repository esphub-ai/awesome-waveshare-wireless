// SPDX-License-Identifier: MIT
#include "eh_agent.h"
#include "esp_sleep.h"

void waveshare_demo_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
    waveshare_demo_main();
}

// SDK 9.1.0's own Wi-Fi handoff serializes with scans and reconnects.
esp_err_t eh_wifi_set_managed(bool enabled);

esp_err_t waveshare_sleep_with_wifi_paused(void)
{
    esp_err_t err = eh_wifi_set_managed(false);
    if (err != ESP_OK) return err;

    const esp_err_t sleep_result = esp_light_sleep_start();
    err = eh_manage_wifi();
    if (err != ESP_OK) return err;
    return sleep_result;
}
