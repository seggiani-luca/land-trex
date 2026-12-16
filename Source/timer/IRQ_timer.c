#include "LPC17xx.h"
#include "timer.h"

// Timer callback table
TimerCallback timerCallbackTable[NUM_TIMERS] = {0};

void TIMER0_IRQHandler(void) {
    // Call callback
    if(timerCallbackTable[0]) timerCallbackTable[0]();
    
    // Clear interrupt flag
    LPC_TIM0->IR = 0x3F;
}

void TIMER1_IRQHandler(void) {
    // Call callback
    if(timerCallbackTable[1]) timerCallbackTable[1]();
    
    // Clear interrupt flag
    LPC_TIM1->IR = 0x3F;
}

void TIMER2_IRQHandler(void) {
    // Call callback
    if(timerCallbackTable[2]) timerCallbackTable[2]();
    
    // Clear interrupt flag
    LPC_TIM2->IR = 0x3F;
}

void TIMER3_IRQHandler(void) {
    // Call callback
    if(timerCallbackTable[3]) timerCallbackTable[3]();
    
    // Clear interrupt flag
    LPC_TIM3->IR = 0x3F;
}