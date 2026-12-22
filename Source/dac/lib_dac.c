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
    return (sample / DAC_CHANNELS) / DAC_VOLUME_DIVISOR;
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

// Original music sequence pointer (for looping)
volatile DacSequence DacOrigMusicSequence;

// Current music sequence pointer
volatile DacSequence DacMusicSequence;

// Sound effect sequence pointer
volatile DacSequence DacEffectSequence;

// Current music sequence tick
volatile uint16_t DacMusicTick;

// Current effect sequence tick
volatile uint16_t DacEffectTick;

// Current DAC sample
volatile uint32_t DacCurrentSample;

// Backup settings for SFX channel
DacChannelSettings SfxBackup;

// Clears all channels
void DacChannelStop(void) {
	// Go through channels, clearing note
    size_t i;
    for(i = 0; i < DAC_CHANNELS; i++) {
        DacChannelTable[i].settings.velocity = 0;
        DacChannelTable[i].phase = 0;
    }
}

// MIDI note frequency map
static const uint16_t DacNoteFrequencies[128] = {
       8,    9,   10,   10,   11,   12,   13,   14,
      15,   16,   17,   18,   19,   21,   22,   23,
      25,   26,   28,   29,   31,   33,   35,   37,
      39,   41,   44,   46,   49,   52,   55,   58,
      62,   65,   69,   73,   78,   82,   87,   92,
      98,  104,  110,  117,  123,  131,  139,  147,
     156,  165,  175,  185,  196,  208,  220,  233,
     247,  262,  277,  294,  311,  330,  349,  370,
     392,  415,  440,  466,  494,  523,  554,  587,
     622,  659,  698,  740,  784,  831,  880,  932,
     988, 1047, 1109, 1175, 1245, 1319, 1397, 1480,
    1568, 1661, 1760, 1865, 1976, 2093, 2217, 2349,
    2489, 2637, 2794, 2960, 3136, 3322, 3520, 3729,
    3951, 4186, 4435, 4699, 4978, 5274, 5588, 5920,
    6272, 6645, 7040, 7459, 7902, 8372, 8870, 9397,
    9956, 10548, 11175, 11840, 12544, 13290, 14080, 14917
};

// Applies a note event to a channel, -1 targets all channels
void DacSequenceEvent(DacNoteEvent* event, int channel) {
    if(event->channel >= DAC_CHANNELS)
        return;
    if(channel != -1 && event->channel != channel)
        return;

    DacChannelSettings* settings;

	// Select channel
	if(channel == -1 &&
	   event->channel == DAC_SFX_CHANNEL &&
	   DacEffectSequence) {
		settings = &SfxBackup;
	}
	else {
		settings = &DacChannelTable[event->channel].settings;
	}

	// Convert from MIDI to my DAC
    switch(event->effect) {
        case FREQUENCY:
            settings->frequency = DacNoteFrequencies[event->value] ;
            break;

        case VELOCITY:
            settings->velocity = event->value * 8;
            break;

        case PWM:
            settings->pwm = event->value;
            break;
    }
}

// Updates current sequence up to given tick, advancing pointer
void DacSequenceStep(void) {
    // Process music sequence
    while(DacMusicSequence &&
          DacMusicSequence->tick <= DacMusicTick) {

        // Check for music end
        if(DacMusicSequence->effect == SENTINEL) {
            DacMusicSequence = DacOrigMusicSequence;
            DacMusicTick = 0;
            
			return;
        }

        // Apply music event to all channels
        DacSequenceEvent((DacNoteEvent*)DacMusicSequence, -1);

        // Advance
        DacMusicSequence++;
    }

    // Process sound effect sequence
    while(DacEffectSequence &&
          DacEffectSequence->tick <= DacEffectTick) {

        // Check for sound effect end
        if(DacEffectSequence->effect == SENTINEL) {
            DacEffectSequence = 0;
            DacEffectTick = 0;
			
			// Revert SFX channel
			DacChannelTable[DAC_SFX_CHANNEL].settings = SfxBackup;

            return;
        }

        // Apply sound effect only to designated channel
        DacSequenceEvent((DacNoteEvent*)DacEffectSequence, DAC_SFX_CHANNEL);

        // Advance
        DacEffectSequence++;
    }
}

void DacSequenceCallback(void) {
    // Do sequence step
    if(++DacCurrentSample >= DAC_SAMPLE_RATE / DAC_SEQUENCE_RATE) {
        // Advance all ticks and reset sample for cleaner waveforms
		DacCurrentSample = 0;
		DacEffectTick++;
        DacMusicTick++;
		
		// Do step
        DacSequenceStep();
    }

    // Get mixed sample
    uint32_t sample = DacMixChannels();
    DacWrite(sample);

    // Advance phase
    DacChannelPhaseStep();
}

void DacSetSequence(DacSequence sequence) {
	// Don't alias
	if(sequence == DacOrigMusicSequence) return;
	
	// Set sequence
    DacMusicSequence = DacOrigMusicSequence = sequence;
    DacCurrentSample = DacMusicTick = 0;

	// Silence all channels
    DacChannelStop();
}

void DacSoundEffect(DacSequence sequence) {
    // Snapshot current music state
    SfxBackup = DacChannelTable[DAC_SFX_CHANNEL].settings;
		
	DacEffectSequence = sequence;
	DacEffectTick = 0;
}

void DacSequenceStop(void) {    // Stop both sequences
    DacMusicSequence = DacOrigMusicSequence = 0;
    DacEffectSequence = 0;

    // Reset timing
    DacMusicTick = 0;
    DacEffectTick = 0;
    DacCurrentSample = 0;
	
	DacChannelStop();
}