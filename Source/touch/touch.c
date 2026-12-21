#include "touch.h"

// Calibration matrix
Matrix matrix;

// Screen samples
Coordinate ScreenSample[3];

// Display samples
Coordinate DisplaySample[3] = {
    { 45,  45 },
    { 45, 270 },
    { 190, 190 }
};

// Sets SPI clock speed
void TouchSetSPISpeed(uint8_t speed) {
    speed &= 0xFE;
    if(speed < 2) speed = 2;

    LPC_SSP1->CPSR = speed;
}

// Initializes ADS7843 SPI interface
static void TouchInitSPI(void) {
    volatile uint32_t dummy;

    // Enable power to SSP1
    LPC_SC->PCONP |= (1 << 10);

    // Configure SSP1 pins
    LPC_PINCON->PINSEL0 &= ~((3UL << 14) | (3UL << 16) | (3UL << 18));
    LPC_PINCON->PINSEL0 |=  ((2UL << 14) | (2UL << 16) | (2UL << 18));

    // Configure SSP1 clock
    LPC_SC->PCLKSEL0 &= ~(3 << 20);
    LPC_SC->PCLKSEL0 |=  (1 << 20);

    // Configure SSP1
    LPC_SSP1->CR0 = 0x0007;
    LPC_SSP1->CR1 = 0x0002;

    TouchSetSPISpeed(SPI_SPEED_500kHz);

    // Wait for transfer to finish
    while(LPC_SSP1->SR & (1 << SSPSR_BSY));

    // Drain SPI RX FIFO
    while(LPC_SSP1->SR & (1 << SSPSR_RNE)) {
        dummy = LPC_SSP1->DR;
    }
}

void TouchInit(void) {
    // Initialize pins
    LPC_GPIO0->FIODIR |=  (1 << 6);
    LPC_GPIO2->FIODIR &= ~(1 << 13);
    TP_CS(1);

    // Initialize SPI
    TouchInitSPI();
}

// Approximate delay in microseconds
static void WaitUs(uint32_t us) {
    volatile uint32_t i;
    volatile uint16_t j;

    for(i = 0; i < us; i++) {
        for(j = 0; j < 12; j++);
    }
}

// Writes a command to ADS7843 and reads the response
static uint8_t TouchWriteCommand(uint8_t command) {
    uint8_t byteRead;

    while(LPC_SSP1->SR & (1 << SSPSR_BSY));

    LPC_SSP1->DR = command;

    while(LPC_SSP1->SR & (1 << SSPSR_BSY));
    while(!(LPC_SSP1->SR & (1 << SSPSR_RNE)));

    byteRead = LPC_SSP1->DR;

    return byteRead;
}

// Reads the ADS7843 ADC value
static int TouchReadADC(void) {
    unsigned short buffer, temp;

    temp = TouchWriteCommand(0x00);
    buffer = temp << 8;

    WaitUs(1);

    temp = TouchWriteCommand(0x00);
    buffer |= temp;

    buffer >>= 4;
    buffer &= 0xFFF;

    return buffer;
}

// Reads the X+ channel
int TouchReadX(void) {
    int value;

    TP_CS(0);
    WaitUs(1);

    TouchWriteCommand(CHX);
    WaitUs(1);

    value = TouchReadADC();

    TP_CS(1);

    return value;
}

// Reads the Y+ channel
int TouchReadY(void) {
    int value;

    TP_CS(0);
    WaitUs(1);

    TouchWriteCommand(CHY);
    WaitUs(1);

    value = TouchReadADC();

    TP_CS(1);

    return value;
}

// Reads both touch panel channels
void TouchReadADCXY(int *x, int *y) {
    int adx, ady;

    adx = TouchReadX();
    WaitUs(1);
    ady = TouchReadY();

    *x = adx;
    *y = ady;
}

// Draws a calibration cross
void TouchDrawCross(uint16_t xPos, uint16_t yPos) {
    LcdPutChar(xPos, yPos, 'X', COLOR_RED, COLOR_WHITE);
}

// Deletes a calibration cross
void TouchDeleteCross(uint16_t xPos, uint16_t yPos) {
    LcdPutChar(xPos, yPos, 'X', COLOR_WHITE, COLOR_WHITE);
}

Coordinate* TouchRead(void) {
    static Coordinate screen;

    int m0, m1, m2;
    int touchX[1], touchY[1], temp[3];
    int buffer[2][9] = { { 0 }, { 0 } };
    uint8_t count = 0;

    do {
        TouchReadADCXY(touchX, touchY);

        buffer[0][count] = touchX[0];
        buffer[1][count] = touchY[0];

        count++;
    } while(!TP_INT_IN && count < 9);

    if(count != 9) return 0;

    // Filter X coordinate
    temp[0] = (buffer[0][0] + buffer[0][1] + buffer[0][2]) / 3;
    temp[1] = (buffer[0][3] + buffer[0][4] + buffer[0][5]) / 3;
    temp[2] = (buffer[0][6] + buffer[0][7] + buffer[0][8]) / 3;

    m0 = temp[0] - temp[1];
    m1 = temp[1] - temp[2];
    m2 = temp[2] - temp[0];

    m0 = m0 > 0 ? m0 : -m0;
    m1 = m1 > 0 ? m1 : -m1;
    m2 = m2 > 0 ? m2 : -m2;

    if(m0 > THRESHOLD && m1 > THRESHOLD && m2 > THRESHOLD)
        return 0;

    if(m0 < m1) {
        if(m2 < m0) screen.x = (temp[0] + temp[2]) / 2;
        else        screen.x = (temp[0] + temp[1]) / 2;
    } else if(m2 < m1) {
        screen.x = (temp[0] + temp[2]) / 2;
    } else {
        screen.x = (temp[1] + temp[2]) / 2;
    }

    // Filter Y coordinate
    temp[0] = (buffer[1][0] + buffer[1][1] + buffer[1][2]) / 3;
    temp[1] = (buffer[1][3] + buffer[1][4] + buffer[1][5]) / 3;
    temp[2] = (buffer[1][6] + buffer[1][7] + buffer[1][8]) / 3;

    m0 = temp[0] - temp[1];
    m1 = temp[1] - temp[2];
    m2 = temp[2] - temp[0];

    m0 = m0 > 0 ? m0 : -m0;
    m1 = m1 > 0 ? m1 : -m1;
    m2 = m2 > 0 ? m2 : -m2;

    if(m0 > THRESHOLD && m1 > THRESHOLD && m2 > THRESHOLD)
        return 0;

    if(m0 < m1) {
        if(m2 < m0) screen.y = (temp[0] + temp[2]) / 2;
        else        screen.y = (temp[0] + temp[1]) / 2;
    } else if(m2 < m1) {
        screen.y = (temp[0] + temp[2]) / 2;
    } else {
        screen.y = (temp[1] + temp[2]) / 2;
    }

    return &screen;
}

uint8_t TouchSetCalibrationMatrix(
    Coordinate* display,
    Coordinate* screen,
    Matrix* calibration
) {
    uint8_t result = 0;

    calibration->Divider =
        ((screen[0].x - screen[2].x) * (screen[1].y - screen[2].y)) -
        ((screen[1].x - screen[2].x) * (screen[0].y - screen[2].y));

    if(calibration->Divider == 0) {
        result = 1;
    } else {
        calibration->An =
            ((display[0].x - display[2].x) * (screen[1].y - screen[2].y)) -
            ((display[1].x - display[2].x) * (screen[0].y - screen[2].y));

        calibration->Bn =
            ((screen[0].x - screen[2].x) * (display[1].x - display[2].x)) -
            ((display[0].x - display[2].x) * (screen[1].x - screen[2].x));

        calibration->Cn =
            (screen[2].x * display[1].x - screen[1].x * display[2].x) * screen[0].y +
            (screen[0].x * display[2].x - screen[2].x * display[0].x) * screen[1].y +
            (screen[1].x * display[0].x - screen[0].x * display[1].x) * screen[2].y;

        calibration->Dn =
            ((display[0].y - display[2].y) * (screen[1].y - screen[2].y)) -
            ((display[1].y - display[2].y) * (screen[0].y - screen[2].y));

        calibration->En =
            ((screen[0].x - screen[2].x) * (display[1].y - display[2].y)) -
            ((display[0].y - display[2].y) * (screen[1].x - screen[2].x));

        calibration->Fn =
            (screen[2].x * display[1].y - screen[1].x * display[2].y) * screen[0].y +
            (screen[0].x * display[2].y - screen[2].x * display[0].y) * screen[1].y +
            (screen[1].x * display[0].y - screen[0].x * display[1].y) * screen[2].y;
    }

    return result;
}

// Converts screen coordinates to display coordinates
uint8_t TouchGetDisplayPoint(
    Coordinate* display,
    Coordinate* screen,
    Matrix* calibration
) {
    uint8_t result = 1;

    if(screen != 0) {
        if(calibration->Divider != 0) {
            // XD = AX + BY + C
            display->x = (
                (calibration->An * screen->x) +
                (calibration->Bn * screen->y) +
                calibration->Cn
            ) / calibration->Divider;

            // YD = DX + EY + F
            display->y = (
                (calibration->Dn * screen->x) +
                (calibration->En * screen->y) +
                calibration->Fn
            ) / calibration->Divider;
        } else {
            result = 0;
        }
    } else {
        result = 0;
    }

    return result;
}

void TouchCalibrate(void) {
    uint8_t i;
    Coordinate* point;

    LcdClear(COLOR_WHITE);
    LcdPrintf(0, 10, COLOR_BLACK, COLOR_WHITE,
        "   Premi le   per calibrare   ");
    LcdPutChar(96, 10, 'X', COLOR_RED, COLOR_WHITE);

    for(i = 0; i < 3; i++) {
        #ifndef SIMULATOR
        WaitUs(1000 * 500);
        #else
        WaitUs(1000 * 50);
        #endif

        TouchDrawCross(DisplaySample[i].x, DisplaySample[i].y);

        do {
            point = TouchRead();
        } while(point == 0);

        ScreenSample[i].x = point->x;
        ScreenSample[i].y = point->y;

        TouchDeleteCross(DisplaySample[i].x, DisplaySample[i].y);
    }

    TouchSetCalibrationMatrix(&DisplaySample[0], &ScreenSample[0], &matrix);
}

// Quick strlen() helper
static uint32_t strlen(const char* str) {
    uint32_t cnt = 0;
    while(*(str++)) cnt++;
    return cnt;
}

void TouchButton(
    int x, int y,
    int w, int h,
    const char* label,
    color fg, color bg,
    TouchCallback cback
) {
    int textWidth;

    // Draw button
    LcdRectangle(x, y, w, h, fg, bg);

    // Draw label
    textWidth = strlen(label) * 8;
    LcdPutString(
        x + (w - textWidth) / 2,
        y + (h - 16) / 2,
        (char*)label, fg, bg
    );

    // Get touch point
    Coordinate display; // Contains result
    
    Coordinate* raw = TouchRead();                // Filtered ADC coordinates
    TouchGetDisplayPoint(&display, raw, &matrix); // Calibrated LCD coordinates
    
    // Check if contains
    int pressed =
        (display.x > x && display.x < x + w) &&
        (display.y > y && display.y < y + h);
        
    // Call callback if needed
    if(pressed) cback();
}