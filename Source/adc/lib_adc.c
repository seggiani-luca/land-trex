#include "LPC17xx.h"
#include "adc.h"

void AdcInit(void) {
    // Configure P1.31 as AD0.5
    LPC_PINCON->PINSEL3 |= (3UL << 30);

    // Enable power to ADC block
    LPC_SC->PCONP |= (1UL << 12);

    // Configure ADC
    LPC_ADC->ADCR = (1UL << 5)  |  // Select AD0.5
                    (4UL << 8)  |  // ADC clock is 25MHz / 5
                    (1UL << 21);   // Enable ADC

    // Enable global ADC interrupt
    LPC_ADC->ADINTEN = (1UL << 8);

    // Enable ADC interrupt in NVIC
    NVIC_EnableIRQ(ADC_IRQn);
}

void AdcStartConversion(void) {
    LPC_ADC->ADCR |= (1UL << 24);
}
