#ifndef TOUCH_H
#define TOUCH_H

#include "LPC17xx.h"
#include "lcd.h"

// Touch panel coordinates
typedef struct {
    uint16_t x;
    uint16_t y;
} Coordinate;

// Touch panel calibration matrix
typedef struct {
    long double An, Bn, Cn;
    long double Dn, En, Fn;
    long double Divider;
} Matrix;

// Calibration data
extern Coordinate ScreenSample[3];
extern Coordinate DisplaySample[3];
extern Matrix matrix;
extern Coordinate display;

// Calibration threshold
#define THRESHOLD 2

// Touch panel channels
#define CHX 0x90  // Y+ channel
#define CHY 0xD0  // X+ channel

// SPI status flags
#define SSPSR_RNE 2
#define SSPSR_BSY 4

// SPI clock divider (PCLK / CPSR)
#define SPI_SPEED_4MHz   18
#define SPI_SPEED_2MHz   36
#define SPI_SPEED_1MHz   72
#define SPI_SPEED_500kHz 144
#define SPI_SPEED_400kHz 180

// Touch panel interface
#define TP_CS(a) \
    if(a) LPC_GPIO0->FIOSET = (1 << 6); \
    else  LPC_GPIO0->FIOCLR = (1 << 6)

// Touch panel interrupt
#define TP_INT_IN (LPC_GPIO2->FIOPIN & (1 << 13))

// Initializes the touch panel
void TouchInit(void);

// Reads touch panel coordinates
Coordinate* TouchRead(void);

// Calibrates the touch panel
void TouchCalibrate(void);

// Sets the calibration matrix
uint8_t TouchSetCalibrationMatrix(
    Coordinate* displayPtr,
    Coordinate* screenPtr,
    Matrix* matrixPtr
);

// Converts screen coordinates to display coordinates
uint8_t TouchGetDisplayPoint(
    Coordinate* displayPtr,
    Coordinate* screenPtr,
    Matrix* matrixPtr
);

// Type for touch panel callback
typedef void (*TouchCallback)();

// Creates a button on the touch panel
void TouchButton(
    int x, int y,
    int w, int h,
    const char* label,
    color fg, color bg,
    TouchCallback cback
);

#endif