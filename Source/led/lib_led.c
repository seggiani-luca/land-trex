#include "LPC17xx.h"
#include "led.h"

void LedInit(void) {
    // Pin mode of LED GPIO
    LPC_PINCON->PINSEL4 &= 0xFFFF0000;
    
    // LEDs on PORT2 defined as output)
    LPC_GPIO2->FIODIR   |= 0x000000FF;
    
    // Initialize LEDs at OFF
    LedAllOff();
}