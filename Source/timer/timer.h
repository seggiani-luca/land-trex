#ifndef TIMER_H
#define TIMER_H

#include <stdint.h>

// Number of timers
#define NUM_TIMERS 4

// Core frequency of timers
#define TIMER_CORE_FREQ (25 * 1000 * 1000) // 25 MHz

// Timer callback types
typedef enum {
    TIMER_REPEAT   = 0,
    TIMER_ONE_TIME = 1,
    NUM_TIMER_TYPES
} TimerType;

// Type for timer callback
typedef void (*TimerCallback)(void);

// Initialize timer
void TimerInit(
    uint8_t timerNum,
    uint32_t timerPeriod, // in us
    TimerType type,
    TimerCallback cback
);

// Enable timer
void TimerEnable(uint8_t timerNum);

// Disable timer
void TimerDisable(uint8_t timerNum);

// Reset timer
void TimerReset(uint8_t timerNum);

// Timer interrupt handlers
void TIMER0_IRQHandler(void);
void TIMER1_IRQHandler(void);
void TIMER2_IRQHandler(void);
void TIMER3_IRQHandler(void);

#endif
