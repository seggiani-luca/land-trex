#ifndef DAC_H
#define DAC_H

#include <stdint.h>

// Initializes the DAC
void DacInit(void);

// Writes value 0-1023 to DAC
void DacWrite(uint16_t val);

// Sample rate of DAC (in Hz)
#define DAC_SAMPLE_RATE 16000

// Type for audio sampler functions 
typedef struct DacAudioChannel DacAudioChannel;
typedef uint32_t (*DacSampler)(DacAudioChannel* channel);

// Definition of settings per audio channel
typedef struct {
	// Normal channel settings
	uint32_t frequency;   // in Hertz, below half the sampling rate to make Nyquist happy
	uint32_t velocity;    // velocity, must be in range [0-1023]

	// Sampler-specific settings
	union {
		// Pulse wave settings
		struct {
			uint32_t pwm; // PWM of pulse wave, over 100
		} pulse;
	} samplerSettings;
} DacChannelSettings;

// Definition of audio channel
struct DacAudioChannel {
	// Sampler function
	DacSampler sampler;

	// Channel settings
	DacChannelSettings settings;

	// Channel phase
	uint32_t phase;
};

// Sawtooth wave sampler
uint32_t SawtoothSampler(DacAudioChannel* channel);

// Pulse wave sampler
uint32_t PulseSampler(DacAudioChannel* channel);

// Triangle wave sampler
uint32_t TriangleSampler(DacAudioChannel* channel);

// Number of DAC audio channels
#define DAC_CHANNELS 3

// Channel table
extern DacAudioChannel DacChannelTable[DAC_CHANNELS];

// Definition of note event
typedef struct {
	// Tick of event
	uint32_t tick;

	// Channel affected by event
	uint32_t channel;

	// New channel settings at tick
	// Frequency at 0 signals end of sequence
	DacChannelSettings settings;
} DacNoteEvent;

// Update rate of DAC sequencer (in Hz)
#define DAC_SEQUENCE_RATE 10 

// A sequence is a series of note events
typedef DacNoteEvent* DacSequence;

// Current sequence pointer
extern DacSequence DacCurrentSequence; 

// Current sequence tick
extern uint32_t DacCurrentTick;

// Current DAC sample 
extern uint32_t DacCurrentSample;

// Callback for sequence playback
// Just call this in a timer at DAC_SAMPLE_RATE and listen to the music
void DacSequenceCallback();

// Stops current DAC sequence
void DacSequenceStop();

// Sets current DAC sequence
void DacSetSequence(DacSequence sequence);

#endif
