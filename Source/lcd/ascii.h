#ifndef ASCII_LIB_H
#define ASCII_LIB_H

#include <stdint.h>

// Font selection
#define ASCII_8X16_System

// Gets the bitmap data for an ASCII character
void GetCharacterBuffer(uint8_t* buffer, uint8_t code);

#endif
