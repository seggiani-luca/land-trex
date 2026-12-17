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

void TestSprites() {
    LcdClear(COLOR_BLACK);

    // Sprite test entries
    struct {
        const char* name;
        uint16_t u, v, w, h;
    } sprites[] = {
        { "DINO_IDLE",       DINO_IDLE },
        { "DINO_RUN_0",      DINO_RUN_0 },
        { "DINO_RUN_1",      DINO_RUN_1 },
        { "DINO_BAMBOOZLED", DINO_BAMBOOZLED },
        { "DINO_CROUCH_0",   DINO_CROUCH_0 },
        { "DINO_CROUCH_1",   DINO_CROUCH_1 },
        { "BIRD_0",          BIRD_0 },
        { "BIRD_1",          BIRD_1 },
        { "CACTUS_0",        CACTUS_0 },
        { "CACTUS_1",        CACTUS_1 },
        { "GROUND_0",        GROUND_0 },
        { "GROUND_1",        GROUND_1 },
        { "GROUND_2",        GROUND_2 }
    };

    const int count = sizeof(sprites) / sizeof(sprites[0]);

    int x = 8;
    int y = 8;
    int i;

    for(i = 0; i < count; i++) {
        LcdPrintf(
            x, y,
            COLOR_WHITE, COLOR_BLACK,
            "%s", sprites[i].name
        );

        LcdPutSprite(
            sprites[i].u,
            sprites[i].v,
            sprites[i].w,
            sprites[i].h,
            x,
            y + 16,
            COLOR_WHITE,
            COLOR_BLACK
        );

        // Advance to next entry
        y += 16 + sprites[i].h * 8 + 8;

        // Wrap to next column
        if(y + 32 > MAX_Y) {
            y = 8;
            x += 120;
        }
    }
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
    
    // Test sprites == TODO REMOVE ==
    TestSprites();
    while(1);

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
