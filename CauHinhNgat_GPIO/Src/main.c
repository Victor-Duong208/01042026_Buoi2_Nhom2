#include <stdint.h>
#include <timer.h>
#include <Ucglib.h>

static ucg_t ucg;

int main(void)
{
    SystemCoreClockUpdate();    // cập clock
    TimerInit();                // để khởi tạo chức năng timer.

    // Khởi tạo LCD
    Ucglib4WireSW_SPI_begin(&ucg, UCG_FONT_MODE_SOLID);
    ucg_ClearScreen(&ucg);

    ucg_SetFont(&ucg, ucg_font_helvR08_tf);  // lựa chọn font chữ và cỡ chữ
    ucg_SetColor(&ucg, 0, 255, 255, 255);    // chọn màu chữ là màu trắng
    ucg_SetColor(&ucg, 1, 0, 0, 0);          // màu background là màu đen
    ucg_SetRotate180(&ucg);                  // quay màn hình lại 180 độ

    ucg_DrawString(&ucg, 0, 12, 0, "I love Embedded"); // in dòng chữ ra LCD
    ucg_DrawString(&ucg, 0, 26, 0, "Programming");

    /* Loop forever */
    while(1)
    {
        processTimerScheduler();
    }
}
#include "stm32f401re_gpio.h"
#include "stm32f401re_rcc.h"

// Macro
#define LED_PORT    GPIOA
#define LED_PIN     GPIO_Pin_0

#define BUZZER_PORT GPIOC
#define BUZZER_PIN  GPIO_Pin_9

#define BUTTON_PORT GPIOB
#define BUTTON_PIN  GPIO_Pin_3

void delay_ms(int time)
{
    for(int i = 0; i < time * 5000; i++);
}

int main(void)
{
    GPIO_InitTypeDef GPIO_InitStruct;

    // ===== BẬT CLOCK =====
    RCC_AHB1PeriphClockCmd(RCC_AHB1Periph_GPIOA, ENABLE);
    RCC_AHB1PeriphClockCmd(RCC_AHB1Periph_GPIOB, ENABLE);
    RCC_AHB1PeriphClockCmd(RCC_AHB1Periph_GPIOC, ENABLE);

    // ===== LED (PA0) =====
    GPIO_InitStruct.GPIO_Pin = LED_PIN;
    GPIO_InitStruct.GPIO_Mode = GPIO_Mode_OUT;
    GPIO_InitStruct.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStruct.GPIO_OType = GPIO_OType_PP;
    GPIO_InitStruct.GPIO_PuPd = GPIO_PuPd_DOWN;
    GPIO_Init(LED_PORT, &GPIO_InitStruct);

    // ===== BUZZER (PC9) =====
    GPIO_InitStruct.GPIO_Pin = BUZZER_PIN;
    GPIO_InitStruct.GPIO_Mode = GPIO_Mode_OUT;
    GPIO_InitStruct.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStruct.GPIO_OType = GPIO_OType_PP;
    GPIO_InitStruct.GPIO_PuPd = GPIO_PuPd_DOWN;
    GPIO_Init(BUZZER_PORT, &GPIO_InitStruct);

    // ===== BUTTON (PB3) =====
    GPIO_InitStruct.GPIO_Pin = BUTTON_PIN;
    GPIO_InitStruct.GPIO_Mode = GPIO_Mode_IN;
    GPIO_InitStruct.GPIO_PuPd = GPIO_PuPd_UP;
    GPIO_Init(BUTTON_PORT, &GPIO_InitStruct);

    while(1)
    {
        // Nhấn nút (vì pull-up nên nhấn = 0)
        if(GPIO_ReadInputDataBit(BUTTON_PORT, BUTTON_PIN) == 0)
        {
            delay_ms(20); // chống rung

            if(GPIO_ReadInputDataBit(BUTTON_PORT, BUTTON_PIN) == 0)
            {
                // BẬT LED + BUZZER
                GPIO_SetBits(LED_PORT, LED_PIN);
                GPIO_SetBits(BUZZER_PORT, BUZZER_PIN);
            }
        }
        else
        {
            // TẮT LED + BUZZER
            GPIO_ResetBits(LED_PORT, LED_PIN);
            GPIO_ResetBits(BUZZER_PORT, BUZZER_PIN);
        }
    }
}
