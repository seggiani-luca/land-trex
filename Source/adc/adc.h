#ifndef ADC_H
#define ADC_H

// Initializes ADC
void AdcInit(void);

// Starts an ADC conversion
void AdcStartConversion(void);

// ADC result bounds
#define ADC_MIN 0
#define ADC_MAX 4096

// ADC result
extern volatile uint16_t AdcResult;

// ADC interrupt handler
void ADC_IRQHandler(void);

#endif
