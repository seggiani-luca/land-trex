#include "LPC17xx.h"
#include "dac.h"
#include <stddef.h>

void DacInit(void) {
    LPC_PINCON->PINSEL1 &= ~(3 << 20);
    LPC_PINCON->PINSEL1 |=  (2 << 20); // P0.26 = AOUT
    LPC_GPIO0->FIODIR |= (1 << 26);    // Needed only for software debugging
}

void DacWrite(uint16_t val) {
    // Value on 10 bits, [15:6] (first 6 are configuration)
    LPC_DAC->DACR = (val & 0x3FF) << 6;
}

// Actual channel table, inspired by C64
DacAudioChannel DacChannelTable[DAC_CHANNELS] = {
    // Channel 1: sawtooth wave
    { .sampler = SawtoothSampler },
    // Channel 2: pulse wave
    { .sampler = PulseSampler },
    // Channel 3: pulse wave
    { .sampler = PulseSampler }
};

uint32_t SawtoothSampler(DacAudioChannel* channel) {
    return (uint32_t)(
        ((uint64_t)channel->phase * channel->settings.velocity) >> 32
    );
}

uint32_t PulseSampler(DacAudioChannel* channel) {
    uint64_t threshold =
        ((uint64_t)channel->settings.pwm << 32) / 100;

    return (uint64_t)channel->phase < threshold
        ? channel->settings.velocity
        : 0;
}

uint32_t TriangleSampler(DacAudioChannel* channel) {
    uint32_t triangle = channel->phase < 0x80000000
        ? channel->phase
        : UINT32_MAX - channel->phase;

    return (uint32_t)(
        ((uint64_t)triangle * channel->settings.velocity) >> 31
    );
}

// Gets a mixed sample from all channels in channel table
uint32_t DacMixChannels(void) {
    uint32_t sample = 0;

	// Go through channels, mixing
    size_t i;
    for(i = 0; i < DAC_CHANNELS; i++) {
        DacAudioChannel* channel = &DacChannelTable[i];
        sample += channel->sampler(channel);
    }

	// Average
    return sample / DAC_CHANNELS;
}

// Advances phase of all channels in channel table by one sample
void DacChannelPhaseStep(void) {
    size_t i;
    for(i = 0; i < DAC_CHANNELS; i++) {
        DacAudioChannel* channel = &DacChannelTable[i];

        // Compute phase step and add
        uint32_t phaseStep = (uint32_t)(
            ((uint64_t)channel->settings.frequency << 32) / DAC_SAMPLE_RATE
        );
        channel->phase += phaseStep;
    }
}

// Current sequence pointer
volatile DacSequence DacCurrentSequence;

// Current sequence tick
volatile uint16_t DacCurrentTick;

// Current DAC sample
volatile uint32_t DacCurrentSample;

void DacSequenceStop(void) {
	// Go through channels, resetting all settings
    size_t i;
    for(i = 0; i < DAC_CHANNELS; i++) {
        DacChannelTable[i].settings.frequency = 0;
        DacChannelTable[i].settings.velocity = 0;
        DacChannelTable[i].settings.pwm = 0;
        DacChannelTable[i].phase = 0;
    }
}

// Applies a note event to a channel
void DacSequenceEvent(DacNoteEvent* event) {
    if(event->channel >= DAC_CHANNELS)
        return;

    DacChannelSettings* settings =
        &DacChannelTable[event->channel].settings;

    switch(event->effect) {
        case FREQUENCY:
            settings->frequency = event->value;
            break;

        case VELOCITY:
            settings->velocity = event->value;
            break;

        case PWM:
            settings->pwm = event->value;
            break;
    }
}

// Updates current sequence up to given tick, advancing pointer
void DacSequenceStep(uint16_t tick) {
    // If no sequence, silence all channels (to be safe)
    if(!DacCurrentSequence) {
        DacSequenceStop();
        return;
    }

    // Read and advance
    while(DacCurrentSequence->tick <= tick) {
        // Check for end
        if(DacCurrentSequence->effect == SENTINEL) {
            DacCurrentSequence = 0;

			// Silence all channels
            DacSequenceStop();
            return;
        }

        // Apply event
        DacSequenceEvent((DacNoteEvent*)DacCurrentSequence);

        // Advance
        DacCurrentSequence++;
    }
}

void DacSequenceCallback(void) {
    // Do sequence step
    if(++DacCurrentSample >= DAC_SAMPLE_RATE / DAC_SEQUENCE_RATE) {
        DacCurrentSample = 0;
        DacCurrentTick++;
        DacSequenceStep(DacCurrentTick);
    }

    // Get mixed sample
    uint32_t sample = DacMixChannels();
    DacWrite(sample);

    // Advance phase
    DacChannelPhaseStep();
}

void DacSetSequence(DacSequence sequence) {
    DacCurrentSequence = sequence;
    DacCurrentSample = DacCurrentTick = 0;

    DacSequenceStop();
}
