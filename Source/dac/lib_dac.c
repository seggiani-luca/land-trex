#include "LPC17xx.h"
#include "dac.h"
#include <stddef.h>

void DacInit(void) {
    LPC_PINCON->PINSEL1 &= ~(3 << 20);
    LPC_PINCON->PINSEL1 |=  (2 << 20); // P0.26 = AOUT
	LPC_GPIO0->FIODIR |= (1<<26);      // Needed only for software debugging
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
		((uint64_t)channel->settings.samplerSettings.pulse.pwm << 32) / 100;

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
uint32_t DacMixChannels() {
	uint32_t sample = 0;

	size_t i;
	for(i = 0; i < DAC_CHANNELS; i++) {
		DacAudioChannel* channel = &DacChannelTable[i];
		sample += channel->sampler(channel);
	}

    return sample / DAC_CHANNELS;
}

// Advances phase of all channels in channel table by one sample
void DacChannelPhaseStep() {
	size_t i;
	for(i = 0; i < DAC_CHANNELS; i++) {
		DacAudioChannel* channel = &DacChannelTable[i];
		
		// compute phase step and add
		uint32_t phaseStep = (uint32_t)(
			((uint64_t)channel->settings.frequency << 32) / DAC_SAMPLE_RATE
		);
		channel->phase += phaseStep;
	}
}

// Current sequence pointer
DacSequence DacCurrentSequence; 

// Current sequence tick
uint32_t DacCurrentTick;

// Current DAC sample 
uint32_t DacCurrentSample;

void DacSequenceStop() {
	size_t i;
	for(i = 0; i < DAC_CHANNELS; i++) {
		DacChannelTable[i].settings.velocity = 0;
		DacChannelTable[i].phase = 0;
	}
}

// Updates current sequence up to given step, advancing pointer 
void DacSequenceStep(uint32_t tick) {
	// If no sequence, silence al channels
	if(!DacCurrentSequence) {
		DacSequenceStop();
		return;
	}

	// Otherwise read and advance
	while(DacCurrentSequence->tick <= tick) {
		// Check for end
		if(DacCurrentSequence->settings.frequency == 0) {
			DacCurrentSequence = 0;
			DacSequenceStop();
			return;
		}

		// Read
		uint32_t channel = DacCurrentSequence->channel;
		if(channel >= DAC_CHANNELS) {
			DacCurrentSequence++;
			continue;
		}
		DacChannelTable[channel].settings = DacCurrentSequence->settings;

		// Advance
		DacCurrentSequence++;
	}
}

void DacSequenceCallback() {	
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
