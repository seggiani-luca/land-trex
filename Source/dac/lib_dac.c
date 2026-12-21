#include "LPC17xx.h"
#include "dac.h"

void DacInit(void) {
    LPC_PINCON->PINSEL1 &= ~(3 << 20);
    LPC_PINCON->PINSEL1 |=  (2 << 20); // P0.26 = AOUT
	LPC_GPIO0->FIODIR |= (1<<26);      // Needed only for software debugging
}

void DacWrite(uint16_t val) {
	// Value on 10 bits, [15:6] (first 6 are configuration)
    LPC_DAC->DACR = (val & 0x3FF) << 6;
}
