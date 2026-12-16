#include "LPC17xx.h"
#include "led.h"
#include "button.h"
#include "timer.h"
#include "rit.h"
#include "joystick.h"
#include "lcd.h"
#include "adc.h"

#ifdef SIMULATOR
extern uint8_t ScaleFlag;
#endif

// Minimum / maximum timer 1 ticks to do a game tick
#define MIN_GAME_SUBTICKS 16  // 16  ms per frame (approx. 60 FPS)
#define MAX_GAME_SUBTICKS 100 // 100 ms per frame         (10 FPS)

// Timer 1 ticks to do a game tick
volatile static int gameSubtickLimit = 0;

// Timer 0 callback: handles ADC conversions
void TimerCallback0(void) {
    AdcStartConversion();
    
    // Read previous result
    gameSubtickLimit =
        (ADC_MAX - AdcResult) * (MAX_GAME_SUBTICKS - MIN_GAME_SUBTICKS)
        / (ADC_MAX - ADC_MIN)
        + MIN_GAME_SUBTICKS;
}

// Game score
volatile static int gameScore = 0;

// Game score multiplier
volatile static int gameMultiplier = 1;

// Minimum / maximum speed
#define MIN_GAME_SPEED 25
#define MAX_GAME_SPEED 180

// Draws the game UI
void GameUI() {
    uint32_t speed =
        (AdcResult - ADC_MIN) * (MAX_GAME_SPEED - MIN_GAME_SPEED)
        / (ADC_MAX - ADC_MIN)
        + MIN_GAME_SPEED;
    
    LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, "%d km/h ", speed);
    LcdPrintf(15 * 8, 0, COLOR_BLACK, COLOR_WHITE, "Punti: %d  ", gameScore);
    LcdPrintf(15 * 8, 16, COLOR_BLACK, COLOR_WHITE, "Multi: %dx", gameMultiplier);
}

// Timer 1 callback: handles game tick
void TimerCallback1(void) {
    // wait to reach the ADC result value to do a tick
    static int gameSubtick = 0;
    if(gameSubtick++ < gameSubtickLimit) return;
    
    // do an actual game tick
    gameSubtick = 0;
    static int gameTick = 0;
    gameTick++;
    
		GameUI();
}

// Main program entry point
int main (void) {
    SystemInit();         // System initialization
    LedInit();            // Led initialization
    ButtonInit();         // Button initialization
    JoystickInit();       // Joystick initialization
    RitInit(RIT_PERIOD);  // Repetitive timer initialization
    RitEnable();
    LcdInit();            // LCD initialization
    AdcInit();            // ADC initialization
    
    // Setup LCD
    LcdClear(COLOR_WHITE);
    
    // Setup timer 0
    TimerInit(
        0,
        10,
        TIMER_REPEAT,
        TimerCallback0
    );
    TimerEnable(0);
    
    // Setup timer 1
    TimerInit(
        1,
        1,
        TIMER_REPEAT,
        TimerCallback1
    );
    TimerEnable(1);
    
    // Set power-down mode
    LPC_SC->PCON |= 0x1;
    LPC_SC->PCON &= ~(0x2);

    // Set sleep on exit
    SCB->SCR |= 0x2;
    
    // Go to sleep
    while (1) {
        __asm("wfi");
    }
}
