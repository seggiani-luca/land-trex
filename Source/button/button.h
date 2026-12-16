#ifndef BUTTON_H
#define BUTTON_H

// Priority of button interrupts
#define BUTTON_PRIO 1

// Initializes buttons
void ButtonInit(void);

// IRQ handler for EINT0 (button INT0)
void EINT0_IRQHandler(void);

// IRQ handler for EINT1 (button KEY1)
void EINT1_IRQHandler(void);

// IRQ handler for EINT2 (button KEY2)
void EINT2_IRQHandler(void);

#endif