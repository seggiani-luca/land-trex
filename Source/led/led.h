#ifndef LED_H
#define LED_H

#include <stdint.h>

// Initializes LEDs
void LedInit(void);

// Turns LED at index num, ON
void LedOn(unsigned int num);

// Turns LED at index num, OFF
void LedOff(unsigned int num);

// Turns all LEDs ON
void LedAllOn(void);

// Turns all LEDs, OFF
void LedAllOff(void);

// Outputs a character (8 bits) on LEDs
void LedOut(uint8_t value);

#endif