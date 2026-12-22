#include "dac.h"

// Jump sound effect
DacNoteEvent Jump_Effect[] = {
    { 0, DAC_SFX_CHANNEL, PWM,       8  },
    { 0, DAC_SFX_CHANNEL, VELOCITY,  127 },
    { 0, DAC_SFX_CHANNEL, FREQUENCY, 75 }, // D#5
    { 1, DAC_SFX_CHANNEL, FREQUENCY, 79 }, // G5
    { 2, DAC_SFX_CHANNEL, FREQUENCY, 83 }, // B5
    { 3, DAC_SFX_CHANNEL, VELOCITY,  0 },
    SEQUENCE_SENTINEL
};

// Death sound effect
DacNoteEvent Dead_Effect[] = {
    { 0, DAC_SFX_CHANNEL, PWM,       50 },
    { 0, DAC_SFX_CHANNEL, VELOCITY,  127 },
    { 0, DAC_SFX_CHANNEL, FREQUENCY, 79 }, // G5
    { 1, DAC_SFX_CHANNEL, FREQUENCY, 75 }, // D#5
    { 2, DAC_SFX_CHANNEL, FREQUENCY, 70 }, // A#4
    { 3, DAC_SFX_CHANNEL, FREQUENCY, 67 }, // G4
    { 4, DAC_SFX_CHANNEL, PWM,       15 },
    { 4, DAC_SFX_CHANNEL, FREQUENCY, 63 }, // D#4
    { 5, DAC_SFX_CHANNEL, FREQUENCY, 57 }, // A3
    { 6, DAC_SFX_CHANNEL, VELOCITY,  70 },
    { 7, DAC_SFX_CHANNEL, FREQUENCY, 51 }, // D#3
    { 9, DAC_SFX_CHANNEL, VELOCITY,  0 },
    SEQUENCE_SENTINEL
};

// Bonus jingle
DacNoteEvent Bonus_Effect[] = {
    { 0, DAC_SFX_CHANNEL, PWM,       12 },
    { 0, DAC_SFX_CHANNEL, VELOCITY,  127 },
    { 0, DAC_SFX_CHANNEL, FREQUENCY, 79 }, // G5
    { 1, DAC_SFX_CHANNEL, FREQUENCY, 83 }, // B5
    { 2, DAC_SFX_CHANNEL, FREQUENCY, 86 }, // D6
    { 3, DAC_SFX_CHANNEL, FREQUENCY, 90 }, // F#6
    { 4, DAC_SFX_CHANNEL, FREQUENCY, 86 }, // D6
    { 5, DAC_SFX_CHANNEL, FREQUENCY, 90 }, // F#6
    { 6, DAC_SFX_CHANNEL, FREQUENCY, 95 }, // B6
    { 7, DAC_SFX_CHANNEL, PWM,       25 },
    { 7, DAC_SFX_CHANNEL, FREQUENCY, 98 }, // D7
    { 9, DAC_SFX_CHANNEL, VELOCITY,  0 },
    SEQUENCE_SENTINEL
};