#ifndef LCD_H
#define LCD_H

#include "LPC17xx.h"
#include <stdarg.h>
#include <stdint.h>

// Tablature space
#define TAB_SPACE 5

// Atlas sprite coordinates
//      Sprite name      u   v   w   h
#define DINO_IDLE        0,  6,  3,  3
#define DINO_RUN_0       3,  6,  3,  3
#define DINO_RUN_1       6,  6,  3,  3
#define DINO_BAMBOOZLED  9,  6,  3,  3
#define DINO_CROUCH_0    12, 6,  4,  2
#define DINO_CROUCH_1    12, 8,  4,  2
#define BIRD_0           16, 6,  3,  3
#define BIRD_1           19, 6,  3,  3
#define CACTUS_0         22, 6,  2,  4
#define CACTUS_1         24, 6,  2,  4
#define GROUND           0,  9, 12,  1

// Table drawing elements (8x8)
//      Element                u   v
#define TABLE_CORNER_TOP_LEFT  26, 6, 1,1
#define TABLE_CORNER_TOP_RIGHT 27, 6, 1,1
#define TABLE_CORNER_BOT_LEFT  26, 7, 1,1
#define TABLE_CORNER_BOT_RIGHT 27, 7, 1,1
#define TABLE_CORNER_HORIZ_SHA 27, 8, 1,1
#define TABLE_CORNER_HORIZ     28, 8, 1,1
#define TABLE_CORNER_VERTI     26, 8, 1,1

// LCD interface pins
#define PIN_EN  (1 << 19)
#define PIN_LE  (1 << 20)
#define PIN_DIR (1 << 21)
#define PIN_CS  (1 << 22)
#define PIN_RS  (1 << 23)
#define PIN_WR  (1 << 24)
#define PIN_RD  (1 << 25)

// LCD interface controls
#define LCD_EN(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_EN)  : (LPC_GPIO0->FIOCLR = PIN_EN))
#define LCD_LE(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_LE)  : (LPC_GPIO0->FIOCLR = PIN_LE))
#define LCD_DIR(x) ((x) ? (LPC_GPIO0->FIOSET = PIN_DIR) : (LPC_GPIO0->FIOCLR = PIN_DIR))
#define LCD_CS(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_CS)  : (LPC_GPIO0->FIOCLR = PIN_CS))
#define LCD_RS(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_RS)  : (LPC_GPIO0->FIOCLR = PIN_RS))
#define LCD_WR(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_WR)  : (LPC_GPIO0->FIOCLR = PIN_WR))
#define LCD_RD(x)  ((x) ? (LPC_GPIO0->FIOSET = PIN_RD)  : (LPC_GPIO0->FIOCLR = PIN_RD))

// Display orientation
#define DISP_ORIENTATION 0

// Display resolution
#if (DISP_ORIENTATION == 90) || (DISP_ORIENTATION == 270)

#define MAX_X 320
#define MAX_Y 240

#elif (DISP_ORIENTATION == 0) || (DISP_ORIENTATION == 180)

#define MAX_X 240
#define MAX_Y 320

#endif

// A color is but an a uint16_t in RGB565 format
typedef uint16_t color;

// LCD colors (RGB565)
#define COLOR_WHITE       0xFFFF
#define COLOR_BLACK       0x0000
#define COLOR_GRAY        0x8410
#define COLOR_LIGHT_GRAY  0xC618
#define COLOR_DARK_GRAY   0x4208

#define COLOR_RED         0xF800
#define COLOR_GREEN       0x07E0
#define COLOR_BLUE        0x001F

#define COLOR_ORANGE      0xFD20
#define COLOR_YELLOW      0xFFE0
#define COLOR_LIME        0x87E0

#define COLOR_CYAN        0x07FF
#define COLOR_SKY_BLUE    0x867D
#define COLOR_NAVY        0x000F

#define COLOR_MAGENTA     0xF81F
#define COLOR_PURPLE      0x801F
#define COLOR_PINK        0xF97F

#define COLOR_BROWN       0xA145
#define COLOR_DARK_GREEN  0x03E0
#define COLOR_TEAL        0x0410

// Initializes the LCD
void LcdInit(void);

// Clears the LCD
void LcdClear(color col);

// Gets LCD point
color LcdGetPoint(uint16_t x, uint16_t y);

// Sets LCD point
void LcdSetPoint(uint16_t x, uint16_t y, color col);

// Puts a char on the LCD
void LcdPutChar(uint16_t x, uint16_t y, char c, color fg, color bg);

// puts sprite on screen from atlas, 8x8.
// The macros above can be used as-is to provide u, v, w, h
void LcdPutSprite(
	uint16_t u, uint16_t v,
	uint16_t w, uint16_t h,
	int x,      int y,
	color fg,   color bg
);

// Puts a number on the LCD
uint16_t LcdPutNum(uint16_t x, uint16_t y, int num, color fg, color bg);

// Puts a string on the LCD
uint16_t LcdPutString(uint16_t x, uint16_t y, char* str, color fg, color bg);

// Minimal printf() on the LCD
// Supports escapes such as \t (single-line only), and printf() identifiers:
// - %s: strings
// - %c: chars
// - %d: numbers (always signed)
void LcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, ...);

// Same as the above function, but accepts a va_list
void vLcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, va_list args);

// Draws a rectangle on the LCD
void LcdRectangle(
    int x, int y,
    int w, int h,
    color fg, color bg
);

#endif
