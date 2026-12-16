#include "LPC17xx.h"
#include "rit.h"
#include "led.h"

// Button debouncing flags
volatile uint32_t int0;
volatile uint32_t key1;
volatile uint32_t key2;

// Input callback table
InputCallback inputCallbackTable[NUM_INPUT_TYPES][NUM_INPUT_SOURCES] = {0};

// Process joystick input and dispatch callbacks
static void RitProcessInput(
    volatile uint32_t* ticks,
    InputSource source,
    int pressed
) {
    if (pressed) {
        // Dispatch down event
        if(inputCallbackTable[INPUT_DOWN][source])
            inputCallbackTable[INPUT_DOWN][source](*ticks);

        // Dispatch press event if needed
        if(*ticks == 1) if(inputCallbackTable[INPUT_PRESS][source])
            inputCallbackTable[INPUT_PRESS][source](*ticks);
        
        (*ticks)++;
    } else {
        if (*ticks == 0) return;

        // Dispatch release event
        if(inputCallbackTable[INPUT_RELEASE][source])
            inputCallbackTable[INPUT_RELEASE][source](*ticks);

        *ticks = 0;
    }
}

// Process button input and re-enable its interrupt on release
static void RitProcessButton(
    volatile uint32_t* ticks,
    InputSource source,
    uint32_t pin,
    uint32_t pincon,
    IRQn_Type irq
) {
    int pressed = (LPC_GPIO2->FIOPIN & (1 << pin)) == 0;

    RitProcessInput(ticks, source, pressed);

    if (!pressed && *ticks == 0) {
        // Re-enable external interrupt
        NVIC_EnableIRQ(irq);
        LPC_PINCON->PINSEL4 |= (1 << pincon);
    }
}

void RIT_IRQHandler(void) {
    // Joystick management flags
    static uint32_t select = 0;
    static uint32_t up = 0;
    static uint32_t down = 0;
    static uint32_t left = 0;
    static uint32_t right = 0;

    // Process joystick inputs
    RitProcessInput(&select, JOYSTICK_SELECT,
        (LPC_GPIO1->FIOPIN & (1 << 25)) == 0);

    RitProcessInput(&down, JOYSTICK_DOWN,
        (LPC_GPIO1->FIOPIN & (1 << 26)) == 0);

    RitProcessInput(&left, JOYSTICK_LEFT,
        (LPC_GPIO1->FIOPIN & (1 << 27)) == 0);

    RitProcessInput(&right, JOYSTICK_RIGHT,
        (LPC_GPIO1->FIOPIN & (1 << 28)) == 0);

    RitProcessInput(&up, JOYSTICK_UP,
        (LPC_GPIO1->FIOPIN & (1 << 29)) == 0);

    // Process buttons
    if (int0 >= 1) {
        RitProcessButton(&int0, BUTTON_INT0, 10, 20, EINT0_IRQn);
    }

    if (key1 >= 1) {
        RitProcessButton(&key1, BUTTON_KEY1, 11, 22, EINT1_IRQn);
    }

    if (key2 >= 1) {
        RitProcessButton(&key2, BUTTON_KEY2, 12, 24, EINT2_IRQn);
    }

    // Clear interrupt flag
    LPC_RIT->RICTRL |= 0x1;
}

void RitSetInputCallback(
    InputCallback cback,
    InputSource source,
    InputType type
) {
    if ((unsigned int)type >= NUM_INPUT_TYPES) return;
    if ((unsigned int)source >= NUM_INPUT_SOURCES) return;

    // Set input callback
    inputCallbackTable[type][source] = cback;
}