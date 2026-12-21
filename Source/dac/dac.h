#ifndef DAC_H
#define DAC_H

#include <stdint.h>

// Initializes the DAC
void DacInit(void);

// Writes value 0-1023 to DAC
void DacWrite(uint16_t val);

#endif
