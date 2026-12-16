#include "LPC17xx.h"
#include "adc.h"
#include "led.h"

volatile uint16_t AdcResult;

void ADC_IRQHandler(void) {
    // Read conversion result
    AdcResult = (LPC_ADC->ADGDR >> 4) & 0xFFF;
}
