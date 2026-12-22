#ifndef DAC_H
#define DAC_H

#include <stdint.h>

// Initializes the DAC
void DacInit(void);

// Writes value 0-1023 to DAC
void DacWrite(uint16_t val);

// Sample rate of DAC (in Hz)
#define DAC_SAMPLE_RATE 22050 // not CD quality but low enough to keep the game code running

// Type for audio sampler functions 
typedef struct DacAudioChannel DacAudioChannel;
typedef uint32_t (*DacSampler)(DacAudioChannel* channel);

// Definition of settings per audio channel
typedef struct {
	// Normal channel settings
	uint32_t frequency; // in Hertz, below half the sampling rate to make Nyquist happy
	uint32_t velocity;  // velocity, must be in range [0-1023]

	// Sampler-specific settings
	uint32_t pwm;       // PWM of pulse wave, over 100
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

// Possible affected values by note event
#define FREQUENCY 1
#define VELOCITY  2
#define PWM       3
#define SENTINEL  4

// Global volume divisor
#define DAC_VOLUME_DIVISOR 3

// Definition of note event
typedef struct __attribute__((packed)) {
    uint16_t tick   : 12;
    uint16_t channel: 2;
    uint16_t effect : 3;
    uint16_t value  : 7;
} DacNoteEvent;

// Sentinel for end of sequence
#define SEQUENCE_SENTINEL { 0, 0, SENTINEL, 0 }

// Update rate of DAC sequencer (in Hz)
#define DAC_SEQUENCE_RATE 10 // sixteenth note at 120 BPM, should be enough

// Channel designated to SFX
#define DAC_SFX_CHANNEL 2

// A sequence is a series of note events
typedef DacNoteEvent* DacSequence;

// Callback for sequence playback
// Just call this in a timer at DAC_SAMPLE_RATE and listen to the music
void DacSequenceCallback();

// Stops current DAC sequence
void DacSequenceStop();

// Sets current DAC sequence
void DacSetSequence(DacSequence sequence);

// Plays sound on top of music
void DacSoundEffect(DacSequence sequence);

#endif
