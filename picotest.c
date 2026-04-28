#include <stdio.h>
#include "pico/stdlib.h"

int main() {
    // 標準出力（USBシリアル）の初期化
    stdio_init_all();

    // Raspberry Pi Pico のオンボードLEDピンを取得 (通常はGPIO 25)
    const uint LED_PIN = PICO_DEFAULT_LED_PIN;
    
    // ピンの初期化と出力モードへの設定
    gpio_init(LED_PIN);
    gpio_set_dir(LED_PIN, GPIO_OUT);

    while (true) {
        // LED点灯
        gpio_put(LED_PIN, 1);
        printf("LED ON\n");
        sleep_ms(500); // 500ミリ秒待機

        // LED消灯
        gpio_put(LED_PIN, 0);
        printf("LED OFF\n");
        sleep_ms(500); // 500ミリ秒待機
    }

    return 0;
}
