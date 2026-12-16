#include "LPC17xx.h"
#include "led.h"

// Number of LEDs on the board
#define LED_NUM 8

// Mask for LED bits corresponding to indices
const unsigned long led_mask[] = {
    1UL << 7, 1UL << 6, 1UL << 5, 1UL << 4,
    1UL << 3, 1UL << 2, 1UL << 1, 1UL << 0
};

// Turn on requested LED
void LedOn(unsigned int num) {
    LPC_GPIO2->FIOPIN |= led_mask[num];
}

// Turn off requested LED
void LedOff(unsigned int num) {
    LPC_GPIO2->FIOPIN &= ~led_mask[num];
}

// Turn on all LEDs
void LedAllOn(void) {
    LPC_GPIO2->FIOSET = 0x000000FF;
}

// Turn off all LEDs
void LedAllOff(void) {
    LPC_GPIO2->FIOCLR = 0x000000FF;
}

// Output value to LEDs
void LedOut(uint8_t value) {
    int i;

    for (i = 0; i < LED_NUM; i++) {
        if (value & (1 << i)) {
            LedOn(i);
        } else {
            LedOff(i);
        }
    }
}