#include "button.h"
#include "LPC17xx.h"

void ButtonInit(void) {
    // Select external interrupt pins
    LPC_PINCON->PINSEL4 |= (1 << 20);
    LPC_PINCON->PINSEL4 &= ~(1 << 21);

    LPC_PINCON->PINSEL4 |= (1 << 22);
    LPC_PINCON->PINSEL4 &= ~(1 << 23);

    LPC_PINCON->PINSEL4 |= (1 << 24);
    LPC_PINCON->PINSEL4 &= ~(1 << 25);

    // Configure edge-sensitive, falling-edge triggering
    LPC_SC->EXTMODE = 0x7;
    LPC_SC->EXTPOLAR = 0;

    // Enable interrupts and set priorities
    NVIC_EnableIRQ(EINT2_IRQn);
    NVIC_SetPriority(EINT2_IRQn, BUTTON_PRIO);

    NVIC_EnableIRQ(EINT1_IRQn);
    NVIC_SetPriority(EINT1_IRQn, BUTTON_PRIO + 1);

    NVIC_EnableIRQ(EINT0_IRQn);
    NVIC_SetPriority(EINT0_IRQn, BUTTON_PRIO + 2);
}