#include "button.h"
#include "LPC17xx.h"
#include "timer.h"
#include "led.h"

// Button debouncing flags, declared in IRQ_rit.c
extern volatile int int0;
extern volatile int key1;
extern volatile int key2;

// INT0
void EINT0_IRQHandler (void) {
    // Disable button interrupts
    NVIC_DisableIRQ(EINT0_IRQn);
    
    // Disable this GPIO
    LPC_PINCON->PINSEL4 &= ~(1 << 20);

    // Signal for debounce
    int0 = 1;

    // Clear pending interrupt
    LPC_SC->EXTINT = (1 << 0);
}

// KEY1
void EINT1_IRQHandler (void) {
    // Disable button interrupts
    NVIC_DisableIRQ(EINT1_IRQn);
    
    // Disable this GPIO
    LPC_PINCON->PINSEL4 &= ~(1 << 22);

    // Signal for debounce
    key1 = 1;

    // Clear pending interrupt
    LPC_SC->EXTINT = (1 << 1);
}

// KEY2
void EINT2_IRQHandler (void) {
    // Disable button interrupts
    NVIC_DisableIRQ(EINT2_IRQn);
    
    // Disable this GPIO
    LPC_PINCON->PINSEL4 &= ~(1 << 24);

    // Signal for debounce
    key2 = 1;

    // Clear pending interrupt
    LPC_SC->EXTINT = (1 << 2);
}