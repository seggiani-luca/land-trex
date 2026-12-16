#include "LPC17xx.h"
#include "joystick.h"

void JoystickInit(void) {
    // Configure select as GPIO input
    LPC_PINCON->PINSEL3 &= ~(3 << 18);
    LPC_GPIO1->FIODIR &= ~(1 << 25);

    // Configure down as GPIO input
    LPC_PINCON->PINSEL3 &= ~(3 << 20);
    LPC_GPIO1->FIODIR &= ~(1 << 26);

    // Configure left as GPIO input
    LPC_PINCON->PINSEL3 &= ~(3 << 22);
    LPC_GPIO1->FIODIR &= ~(1 << 27);

    // Configure right as GPIO input
    LPC_PINCON->PINSEL3 &= ~(3 << 24);
    LPC_GPIO1->FIODIR &= ~(1 << 28);

    // Configure up as GPIO input
    LPC_PINCON->PINSEL3 &= ~(3 << 26);
    LPC_GPIO1->FIODIR &= ~(1 << 29);
}