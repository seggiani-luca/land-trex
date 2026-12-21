#include "lcd.h"
#include "atlas.h"
#include <stddef.h>

// Mask for LCD data
#define LCD_DATA_MASK 0xFF

// Configure LCD control pins
static void LcdConfig(void) {
    LPC_PINCON->PINSEL1 &= ~0x03FFF000;
	LPC_GPIO0->FIODIR |= 0x03F80000;
	LPC_GPIO0->FIOSET = 0x03F80000;
}

// Send data to LCD
static void LcdSend(uint16_t data) {
	LPC_GPIO2->FIODIR |= LCD_DATA_MASK;

	LCD_DIR(1);
	LCD_EN(0);
    
    LPC_GPIO2->FIOCLR = 0xFF;
    LPC_GPIO2->FIOSET = data & 0xFF;

	LCD_LE(1);
    LCD_LE(0);
    
    LPC_GPIO2->FIOCLR = 0xFF;
    LPC_GPIO2->FIOSET = (data >> 8) & 0xFF;
}

// Approximate delay in cycles
static void WaitCycle(volatile int count) {
	while (count--);
}

// Read data from LCD
static uint16_t LcdRead(void) {
	uint16_t value;

	LPC_GPIO2->FIODIR &= ~LCD_DATA_MASK;

	LCD_DIR(0);
	LCD_EN(0);
	WaitCycle(30);

	value = LPC_GPIO2->FIOPIN0;

	LCD_EN(1);
	WaitCycle(30);

	value = (value << 8) | LPC_GPIO2->FIOPIN0;

	LCD_DIR(1);

	return value;
}

// Write register index
static void LcdWriteIndex(uint16_t index) {
	LCD_CS(0);
	LCD_RS(0);
	LCD_RD(1);

	LcdSend(index);
	WaitCycle(22);

	LCD_WR(0);
	WaitCycle(1);
	LCD_WR(1);

	LCD_CS(1);
}

// Write register data
static void LcdWriteData(uint16_t data) {
	LCD_CS(0);
	LCD_RS(1);

	LcdSend(data);

	LCD_WR(0);
	WaitCycle(1);
	LCD_WR(1);

	LCD_CS(1);
}

// Read register data
static uint16_t LcdReadData(void) {
	uint16_t value;

	LCD_CS(0);
	LCD_RS(1);
	LCD_WR(1);
	LCD_RD(0);

	value = LcdRead();

	LCD_RD(1);
	LCD_CS(1);

	return value;
}

// Write LCD register
static void LcdWriteReg(uint16_t reg, uint16_t value) {
	LcdWriteIndex(reg);
	LcdWriteData(value);
}

// Read LCD register
static uint16_t LcdReadReg(uint16_t reg) {
	LcdWriteIndex(reg);
	return LcdReadData();
}

// Set LCD cursor position
static void LcdSetCursor(uint16_t x, uint16_t y) {
	LcdWriteReg(0x0020, x);
	LcdWriteReg(0x0021, y);
}

// Approximate delay in milliseconds
static void WaitMs(uint16_t ms) {
	volatile uint16_t i;
	volatile uint16_t j;

	for (i = 0; i < ms; i++) {
		for (j = 0; j < 1141; j++);
	}
}

void LcdInit(void) {
	uint16_t deviceCode;

	// Configure LCD control pins
	LcdConfig();
	WaitMs(100);

	// Get device code
	deviceCode = LcdReadReg(0x0000);
	
	// Ensure device code matches
	if(deviceCode != 0x9325 && deviceCode != 0x9328) return;

	// Setup LCD
	LcdWriteReg(0x00E7, 0x0010);
	LcdWriteReg(0x0000, 0x0001);
	LcdWriteReg(0x0001, 0x0100);
	LcdWriteReg(0x0002, 0x0700);
	LcdWriteReg(0x0003, 0x1030);
	LcdWriteReg(0x0004, 0x0000);
	LcdWriteReg(0x0008, 0x0207);
	LcdWriteReg(0x0009, 0x0000);
	LcdWriteReg(0x000A, 0x0000);
	LcdWriteReg(0x000C, 0x0001);
	LcdWriteReg(0x000D, 0x0000);
	LcdWriteReg(0x000F, 0x0000);

	// Power-on sequence
	LcdWriteReg(0x0010, 0x0000);
	LcdWriteReg(0x0011, 0x0007);
	LcdWriteReg(0x0012, 0x0000);
	LcdWriteReg(0x0013, 0x0000);
	WaitMs(50);

	LcdWriteReg(0x0010, 0x1590);
	LcdWriteReg(0x0011, 0x0227);
	WaitMs(50);

	LcdWriteReg(0x0012, 0x009C);
	WaitMs(50);

	LcdWriteReg(0x0013, 0x1900);
	LcdWriteReg(0x0029, 0x0023);
	LcdWriteReg(0x002B, 0x000E);
	WaitMs(50);

	LcdWriteReg(0x0020, 0x0000);
	LcdWriteReg(0x0021, 0x0000);
	WaitMs(50);

	// Display configuration
	LcdWriteReg(0x0030, 0x0007);
	LcdWriteReg(0x0031, 0x0707);
	LcdWriteReg(0x0032, 0x0006);
	LcdWriteReg(0x0035, 0x0704);
	LcdWriteReg(0x0036, 0x1F04);
	LcdWriteReg(0x0037, 0x0004);
	LcdWriteReg(0x0038, 0x0000);
	LcdWriteReg(0x0039, 0x0706);
	LcdWriteReg(0x003C, 0x0701);
	LcdWriteReg(0x003D, 0x000F);
	WaitMs(50);

	// Display window
	LcdWriteReg(0x0050, 0x0000);
	LcdWriteReg(0x0051, 0x00EF);
	LcdWriteReg(0x0052, 0x0000);
	LcdWriteReg(0x0053, 0x013F);

	LcdWriteReg(0x0060, 0xA700);
	LcdWriteReg(0x0061, 0x0001);
	LcdWriteReg(0x006A, 0x0000);

	// Panel control
	LcdWriteReg(0x0080, 0x0000);
	LcdWriteReg(0x0081, 0x0000);
	LcdWriteReg(0x0082, 0x0000);
	LcdWriteReg(0x0083, 0x0000);
	LcdWriteReg(0x0084, 0x0000);
	LcdWriteReg(0x0085, 0x0000);

	LcdWriteReg(0x0090, 0x0010);
	LcdWriteReg(0x0092, 0x0000);
	LcdWriteReg(0x0093, 0x0003);
	LcdWriteReg(0x0095, 0x0110);
	LcdWriteReg(0x0097, 0x0000);
	LcdWriteReg(0x0098, 0x0000);

	// Turn display on
	LcdWriteReg(0x0007, 0x0133);

	LcdWriteReg(0x0020, 0x0000);
	LcdWriteReg(0x0021, 0x0000);
}

void LcdClear(color col) {
	// Cursor to top
	LcdSetCursor(0,0); 
	
	// Clear screen
	LcdWriteIndex(0x0022);
	uint32_t index;
	for(index = 0; index < MAX_X * MAX_Y; index++) {
		LcdWriteData(col);
	}
}

color LcdGetPoint(uint16_t x, uint16_t y) {
    // Cursor to point
    LcdSetCursor(x, y);
    
    // Read screen
	LcdWriteIndex(0x0022); 
    color result;
    result = LcdReadData(); // empty first read
    result = LcdReadData(); 	
    return result;
}

void LcdSetPoint(uint16_t x, uint16_t y, color col) {
    if(x >= MAX_X || y >= MAX_Y) return;
    
	LcdSetCursor(x, y);
	LcdWriteReg(0x0022, col);
}

// Struct for atlas color / alpha info
typedef struct {
	uint8_t color;
	uint8_t alpha;
} AtlasRow;

// Gets 8-bit row from atlas 
static AtlasRow GetAtlasRow(uint16_t u, uint16_t v) {
	size_t idx = u + v * (ATLAS_WIDTH / 8);

	AtlasRow result;
	result.color = atlas_color[idx];
	result.alpha = atlas_alpha[idx];
	return result;
}

// Gets character from atlas
static void GetAtlasCharacter(AtlasRow* buf, char c) {
	// Convert to range
	c -= 32;
	if(c < 0) return;

	size_t u = c % (ATLAS_WIDTH / 8);
	size_t v = (c / (ATLAS_WIDTH / 8)) * 16;

    int i;
	for(i = 0; i < 16; i++) {
		buf[i] = GetAtlasRow(u, v + i);
	}
}

// Gets sprite from atlas, 8x8
static void GetAtlasSprite(
	AtlasRow* buf,
	uint16_t u, uint16_t v,
	uint16_t w, uint16_t h
) {
	v *= 8;

	int x, y;
	size_t i = 0;
	for(x = 0; x < w; x++) {
		for(y = 0; y < h * 8; y++) {
			buf[i++] = GetAtlasRow(u + x, v + y);
		}
	}
}

// Faster row writer, uses auto advancement
static void LcdWriteRow(
    int x,
    int y,
    uint16_t width,
    const color* pixels
) {	
    uint16_t i;
    uint16_t offset;
        
    // Early checks
    if (y < 0 || y >= MAX_Y || x >= MAX_X) return;

    // Clip left edge
    if (x < 0) {
        offset = -x;
        if (offset >= width) return;
        width -= offset;
        x = 0;
    }

    // Clip right edge
    if (x + width > MAX_X)
        width = MAX_X - x;

    if (width == 0) return;
		
    LcdSetCursor(x, y);
    LcdWriteIndex(0x0022);
    
    for(i = 0; i < width; i++) {
        LcdWriteData(pixels[offset + i]);
    }
}

// Decodes an atlas row with transparency,
// foreground and background colors
static void LcdDecodeRow(
    color* dst,
    AtlasRow row,
    uint16_t width,
    color fg,
    color bg
) {
    uint16_t x;
    uint8_t mask;

    for(x = 0; x < width; x++) {
        mask = 1U << (7 - (x % 8));

        dst[x] = !(row.alpha & mask)
            ? bg
            : ((row.color & mask) ? fg : bg);
    }
}

void LcdPutChar(
    uint16_t x,
    uint16_t y,
    char c,
    color fg,
    color bg
) {
    AtlasRow char_buf[16];
    color pixels[8];
    uint16_t row;

    GetAtlasCharacter(char_buf, c);

    for(row = 0; row < 16; row++) {
        LcdDecodeRow(pixels, char_buf[row], 8, fg, bg);
        LcdWriteRow(x, y + row, 8, pixels);
    }
}

void LcdPutSprite(
    uint16_t u, uint16_t v,
    uint16_t w, uint16_t h,
    int x,      int y,
    color fg, color bg
) {
    AtlasRow buf[w * h * 8];
    color pixels[w * 8];
    uint16_t row, col, bit;
    uint8_t mask;
    AtlasRow atlasRow;

    GetAtlasSprite(buf, u, v, w, h);

    for (row = 0; row < h * 8; row++) {
        for (col = 0; col < w; col++) {
            atlasRow = buf[col * h * 8 + row];

            for (bit = 0; bit < 8; bit++) {
                mask = 1U << (7 - bit);

                pixels[col * 8 + bit] = !(atlasRow.alpha & mask)
                    ? bg
                    : ((atlasRow.color & mask) ? fg : bg);
            }
        }

        LcdWriteRow(x, y + row, w * 8, pixels);
    }
}

uint16_t LcdPutNum(uint16_t x, uint16_t y, int num, color fg, color bg) {
    if(num < 0) {
        LcdPutChar(x, y, '-', fg, bg);
        x += 8;
        
        num = -num;
    }
   
    char buf[16];
    int i = 0;
    do {
        buf[i++] = num % 10 + '0';
        num /= 10;
    } while(num);
    
    int j;
    for(j = i - 1; j >= 0; j--) {
        LcdPutChar(x, y, buf[j], fg, bg);
        x += 8;
    }
    
    return x;
}

uint16_t LcdPutString(uint16_t x, uint16_t y, char* str, color fg, color bg) {
    uint8_t c;
    
    // Print all characters
    while((c = *(str++))) {
        LcdPutChar(x, y, c, fg, bg);
        x += 8;
    }
    
    return x;
}

void vLcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, va_list args) {
      while(*fmt) {
		// handle escapes here 
        switch(*fmt) {
            case '\t': {
                do {
                    LcdPutChar(x, y, ' ', fg, bg);
                    x += 8;
                } while((x / 8) % TAB_SPACE != 0);
                
                fmt++;
                continue;
            }
                
            default:
                break;
        }

		// if not a printf() identifier, print character
        if(*fmt != '%') {
            LcdPutChar(x, y, *fmt++, fg, bg);
            x += 8;
            continue;
        }

        fmt++;
        
		// handle print identifiers here 
        switch(*fmt++) {
            case 's': {
                char* str = va_arg(args, char*);

                x = LcdPutString(x, y, str, fg, bg);
                break;
            }

            case 'c': {
                char c = (char)va_arg(args, int);

                LcdPutChar(x, y, c, fg, bg);
                x += 8;
                break;
            }

            case 'd': {
                int num = va_arg(args, int);
                
                x = LcdPutNum(x, y, num, fg, bg);
                break;
            }

            case '%':
                LcdPutChar(x, y, '%', fg, bg);
                x += 8;
                break;

            default:
                break;
        }
    }
    
    // Clear rest of line
    while(x < MAX_X) {
        LcdPutChar(x, y, ' ', fg, bg);
        x += 8;
    }
}

void LcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, ...) {
    va_list args;
    va_start(args, fmt);
    
    vLcdPrintf(x, y, fg, bg, fmt, args);
    
    va_end(args);
}

void LcdRectangle(
    int x, int y,
    int w, int h,
    color fg, color bg
) {
    int i, j;
    int tilesX, tilesY;

    if(w < 16 || h < 16) return;

    tilesX = (w - 16) / 8;
    tilesY = (h - 16) / 8;

    // Put corners
    LcdPutSprite(TABLE_CORNER_TOP_LEFT,  x,         y,         fg, bg);
    LcdPutSprite(TABLE_CORNER_TOP_RIGHT, x + w - 8, y,         fg, bg);
    LcdPutSprite(TABLE_CORNER_BOT_LEFT,  x,         y + h - 8, fg, bg);
    LcdPutSprite(TABLE_CORNER_BOT_RIGHT, x + w - 8, y + h - 8, fg, bg);

    // Put horizontal edges
    for(i = 0; i < tilesX; i++) {
        LcdPutSprite(TABLE_CORNER_HORIZ, x + 8 + i * 8, y,         fg, bg);
        LcdPutSprite(TABLE_CORNER_HORIZ_SHA, x + 8 + i * 8, y + h - 8, fg, bg);
    }

    // Put vertical edges
    for(i = 0; i < tilesY; i++) {
        LcdPutSprite(TABLE_CORNER_VERTI, x,         y + 8 + i * 8, fg, bg);
        LcdPutSprite(TABLE_CORNER_VERTI, x + w - 8, y + 8 + i * 8, fg, bg);
    }
}