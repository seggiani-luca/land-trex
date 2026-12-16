#ifndef RIT_H
#define RIT_H

// Core frequency of repetitive timer
#define RIT_CORE_FREQ (100 * 1000 * 1000) // 100 MHz

// Priority of repetitive timer interrupt
#define RIT_PRIO 4

// Period (in ms) of repetitive timer
#define RIT_PERIOD 10

// Initializes repetitive timer
uint32_t RitInit(uint32_t period);

// Enables repetitive timer
void RitEnable(void);

// Disables repetitive timer
void RitDisable(void);

// Resets repetitive timer
void RitReset(void);

// Repetitive timer interrupt handler
extern void RIT_IRQHandler (void);

// Source types for input callbacks
typedef enum {
    BUTTON_INT0 = 0,
    BUTTON_KEY1 = 1,
    BUTTON_KEY2 = 2,
    JOYSTICK_SELECT = 4,
    JOYSTICK_DOWN   = 5,
    JOYSTICK_LEFT   = 6,
    JOYSTICK_RIGHT  = 7,
    JOYSTICK_UP     = 8,
    NUM_INPUT_SOURCES
} InputSource;

// Event types for input callbacks
typedef enum {
    INPUT_PRESS   = 0,
    INPUT_DOWN    = 1,
    INPUT_RELEASE = 2,
    NUM_INPUT_TYPES
} InputType;

// Type for input callback
typedef void (*InputCallback)(uint32_t ticks);

// Set a callback for input, handled after debouncing
void RitSetInputCallback(
    InputCallback cback,
    InputSource source,
    InputType type
);

#endif