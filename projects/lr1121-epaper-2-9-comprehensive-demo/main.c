// SPDX-License-Identifier: MIT
#include "eh_agent.h"

void waveshare_demo_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    waveshare_demo_main();
}
