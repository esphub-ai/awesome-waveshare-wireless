#include "eh_agent.h"
#include "esp_err.h"

void waveshare_modem_http_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());

    waveshare_modem_http_main();
}
