#include "LPC17xx.h"
#include "timer.h"

// Timer callback table, declared in IRQ_timer.h
extern TimerCallback timerCallbackTable[NUM_TIMERS];

// selects a timer, returning descriptor and IRQ number
static int SelectTimer(int which, LPC_TIM_TypeDef** timer, uint32_t* irq) {
	switch(which) {
		case 0: *timer = LPC_TIM0; *irq = TIMER0_IRQn; return 1;
		case 1: *timer = LPC_TIM1; *irq = TIMER1_IRQn; return 1;
		case 2: *timer = LPC_TIM2; *irq = TIMER2_IRQn; return 1;
		case 3: *timer = LPC_TIM3; *irq = TIMER3_IRQn; return 1;
		default: return 0;
	}
}

// Gets control word per timer period
uint32_t TimerPeriodWord(uint32_t period) {
	uint32_t word = (TIMER_CORE_FREQ / (1000 * 1000)) * period - 1;
    return word;
}

void TimerEnable(uint8_t timerNum) {
    LPC_TIM_TypeDef* timer;
    uint32_t irq;
    if(!SelectTimer(timerNum, &timer, &irq)) return;
    
    // Enable
    timer->TCR = 1;
}

void TimerDisable(uint8_t timerNum) {
    LPC_TIM_TypeDef* timer;
    uint32_t irq;
    if(!SelectTimer(timerNum, &timer, &irq)) return;
    
    // Disable
    timer->TCR = 0;
}

void TimerReset(uint8_t timerNum) {
    LPC_TIM_TypeDef* timer;
    uint32_t irq;
    if(!SelectTimer(timerNum, &timer, &irq)) return;
    
    uint32_t regVal;

    // Reset
    regVal = timer->TCR;
    regVal |= 0x02;
    timer->TCR = regVal;
}

// Initialize timer
void TimerInit(
    uint8_t timerNum,
    uint32_t timerPeriod,
    TimerType type,
    TimerCallback cback
) {
    LPC_TIM_TypeDef* timer;
    uint32_t irq;

    if (!SelectTimer(timerNum, &timer, &irq)) return;
    
    // Force timers on
    switch(timerNum) {
        case 0: LPC_SC->PCONP |= (1 << 1); break;
        case 1: LPC_SC->PCONP |= (1 << 2); break;
        case 2: LPC_SC->PCONP |= (1 << 22); break;
        case 3: LPC_SC->PCONP |= (1 << 23); break;
    }

    // Reset timer
    timer->TCR = 2;
    timer->TC = 0;
    timer->PC = 0;

    // Configure timer mode
    timer->CTCR = 0;
    timer->PR = 0;

    // Configure match register
    timer->MR0 = TimerPeriodWord(timerPeriod);

    if (type == TIMER_REPEAT) {
        timer->MCR = 3;  // Interrupt and reset on MR0
    } else if (type == TIMER_ONE_TIME) {
        timer->MCR = 1;  // Interrupt on MR0, no reset
    }

    // Clear interrupt flags
    timer->IR = 0x3F;

    // Enable interrupt
    NVIC_ClearPendingIRQ(irq);
    NVIC_EnableIRQ(irq);

    // Leave timer disabled
    timer->TCR = 0;
    
    // Setup callback
    timerCallbackTable[timerNum] = cback;
}
