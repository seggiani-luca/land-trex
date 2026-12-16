#include "LPC17xx.h"
#include "rit.h"

// Gets control word per repetitive timer period
static uint32_t RitPeriodWord(uint32_t period) {
    uint32_t word = (RIT_CORE_FREQ / 1000) * period - 1;
    return word;
}

void RitEnable(void) {
    LPC_RIT->RICTRL |= (1 << 3);
}

void RitDisable(void) {
    LPC_RIT->RICTRL &= ~(1 << 3);
}

void RitReset(void) {
    LPC_RIT->RICOUNTER = 0;
}

uint32_t RitInit(uint32_t period) {
    // Set RIT clock
    LPC_SC->PCLKSEL1 &= ~(3 << 26);
    LPC_SC->PCLKSEL1 |= (1 << 26);
    
    // Enable RIT power
    LPC_SC->PCONP |= (1 << 16);

    // Set match value
    uint32_t word = RitPeriodWord(period);
    LPC_RIT->RICOMPVAL = word;
    
    // Clear on match
    LPC_RIT->RICTRL = (1 << 1) |
                      (1 << 2);
                      
    // Reset counter
    LPC_RIT->RICOUNTER = 0;

    // Enable interrupts
    NVIC_EnableIRQ(RIT_IRQn);
    NVIC_SetPriority(RIT_IRQn, RIT_PRIO);

    return 0;
}