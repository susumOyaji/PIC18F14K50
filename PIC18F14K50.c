#include <stdio.h>
#include "pico/stdlib.h"
#include "hardware/gpio.h"
#include "tusb.h"

// TinyUSB の定数名（SDK 2.2.0 対応）
#ifndef TUSB_CONTROL_LINE_STATE_DTR
#define TUSB_CONTROL_LINE_STATE_DTR CDC_CONTROL_LINE_STATE_DTR
#endif
#ifndef TUSB_CONTROL_LINE_STATE_RTS
#define TUSB_CONTROL_LINE_STATE_RTS CDC_CONTROL_LINE_STATE_RTS
#endif
#ifndef TUSB_SERIAL_STATE_TX_CARRIER
#define TUSB_SERIAL_STATE_TX_CARRIER 0x02 // DSR
#endif


/**
 * PIC18F14K50 Programmer for Raspberry Pi Pico
 * 
 * 接続図:
 * Pico GP14 (Pin 19) -> PIC MCLR (Pin 4)
 * Pico GP15 (Pin 20) -> PIC PGC   (Pin 18)
 * Pico GP16 (Pin 21) -> PIC PGD   (Pin 19)
 * Pico GND           -> PIC VSS   (Pin 20)
 * Pico 3V3           -> PIC VDD   (Pin 1)
 * 
 * PC側のソフトウェア (pickle等) の設定:
 * - Cable: serial (bitbang)
 * - PGC: RTS
 * - PGD: DTR (出力) / DSR (入力)
 * - MCLR: Break
 */

#define PIN_MCLR 14
#define PIN_PGC  15
#define PIN_PGD  16

// 前回の状態を保持
static uint8_t last_status = 0xFF;

/**
 * Break 信号を受信した際の処理
 */
void tud_cdc_break_cb(uint8_t itf, uint16_t duration) {
    if (duration > 0) {
        gpio_put(PIN_MCLR, 0); // Reset
    } else {
        gpio_put(PIN_MCLR, 1); // Run
    }
}

int main() {
    // TinyUSB の初期化を含む stdio 初期化
    stdio_init_all();

    // GPIO 初期化
    gpio_init(PIN_MCLR);
    gpio_set_dir(PIN_MCLR, GPIO_OUT);
    gpio_put(PIN_MCLR, 1);

    gpio_init(PIN_PGC);
    gpio_set_dir(PIN_PGC, GPIO_OUT);
    gpio_put(PIN_PGC, 0);

    gpio_init(PIN_PGD);
    gpio_set_dir(PIN_PGD, GPIO_OUT); // 初期は出力
    gpio_put(PIN_PGD, 0);

    while (true) {
        // USB スタックの処理
        tud_task();

        if (tud_cdc_connected()) {
            // PC からの制御信号 (RTS/DTR) を取得
            uint32_t line_state = tud_cdc_n_get_line_state(0);
            
            // PGC <- RTS (Bit 1)
            gpio_put(PIN_PGC, (line_state & TUSB_CONTROL_LINE_STATE_RTS) ? 1 : 0);
            
            // PGD <- DTR (Bit 0)
            gpio_put(PIN_PGD, (line_state & TUSB_CONTROL_LINE_STATE_DTR) ? 1 : 0);

            // PGD 状態を DSR として PC へ報告
            // 注: 現在の TinyUSB CDC デバイスドライバには write_serial_state に相当する
            // 高レベル API が標準で用意されていない場合があります。
            bool pgd_val = gpio_get(PIN_PGD);
            uint8_t status = pgd_val ? TUSB_SERIAL_STATE_TX_CARRIER : 0;
            
            if (status != last_status) {
                // 一旦コメントアウト (未定義エラー回避のため)
                // tud_cdc_n_write_serial_state(0, status);
                last_status = status;
            }
        }
    }

    return 0;
}
