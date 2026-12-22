#include "LPC17xx.h"
#include "led.h"
#include "button.h"
#include "timer.h"
#include "rit.h"
#include "joystick.h"
#include "lcd.h"
#include "adc.h"
#include "touch.h"
#include "dac.h"
#include "sequence.h"
#include "effect.h"

#ifdef SIMULATOR
extern uint8_t ScaleFlag;
#endif

/* SVC handler */

// Forward definition of game reset functions
void GameRecord();
void GameReset();

// SVC handler, shadows [weak] definition in bsp/startup_LPC17xx.s
void SVC_Handler(void) {
    // Record high score
    GameRecord();
    
    // Full reset of game
    GameReset();
}

/* Helpers */

// Random value helper
uint16_t Random() {
    // Number of LFSR taps
    #define NUM_TAPS 4
    
    // LFSR taps
    int taps[NUM_TAPS] = { 10, 12, 13, 15 };
        
    static uint16_t seed = 0x0112;
    
    int in = 0;
    int i;
    for(i = 0; i < NUM_TAPS; i++) {
        in ^= (seed >> taps[i]) & 0x1;
    }
    
    seed = (seed << 1) | in;
    return seed;
}

// Linear mapping helper
float Map(float inmin, float inmax, float outmin, float outmax, float val) {
    return (val - inmin) * (outmax - outmin) / (inmax - inmin) + outmin;
}

/* Game object definitions */

// Bidimensional vector
typedef struct {
    int x; int y;
} Vector2;

// Sprite
typedef struct {
    uint16_t u, v, w, h;
} Sprite;

// Dinosaur states
typedef enum {
    DINOSAUR_IDLE,
    DINOSAUR_RUNNING,
    DINOSAUR_CROUCHING,
    DINOSAUR_DEAD
} DinosaurState;

// Sprite data with hitbox
typedef struct {
    // Sprites
    Sprite sprites[2];

    // Hitbox bounds
    Vector2 bounds;
} SpriteData;

// Dinosaur state data table
SpriteData DinosaurDataTable[] = {
    [DINOSAUR_IDLE] = {
        .sprites = {
            { DINO_IDLE },
            { DINO_IDLE }
        },
        .bounds = { 3 * 8, 2 * 8 }
    },

    [DINOSAUR_RUNNING] = {
        .sprites = {
            { DINO_RUN_0 },
            { DINO_RUN_1 }
        },
        .bounds = { 3 * 8, 2 * 8 }
    },

    [DINOSAUR_CROUCHING] = {
        .sprites = {
            { DINO_CROUCH_0 },
            { DINO_CROUCH_1 }
        },
        .bounds = { 3 * 8, 1 * 8 }
    },

    [DINOSAUR_DEAD] = {
        .sprites = {
            { DINO_BAMBOOZLED },
            { DINO_BAMBOOZLED }
        },
        .bounds = { 3 * 8, 1 * 8 }
    }
};

// Definition of dinosaur
typedef struct {
    // Position of dinosaur
    Vector2 position;
    
    // Velocity
    int verticalVelocity;
    
    // Airborne state (number of jumps left)
    int airborneState;
    
    // Dinosaur state
    DinosaurState state;
    
		// Previous frame state
		Vector2 oldPosition;
		Sprite* oldSprite;
} Dinosaur;

// Obstacle types
typedef enum {
	OBSTACLE_CACTUS_0,
	OBSTACLE_CACTUS_1,
	OBSTACLE_BIRD,
    NUM_OBSTACLE_TYPES
} ObstacleType;

// Obstacle data table
SpriteData ObstacleDataTable[] = {
    [OBSTACLE_CACTUS_0] = {
        .sprites = {
            { CACTUS_0 },
            { CACTUS_0 }
        },
        .bounds = { 1 * 8, 3 * 8 }
    },

    [OBSTACLE_CACTUS_1] = {
        .sprites = {
            { CACTUS_1 },
            { CACTUS_1 }
        },
        .bounds = { 1 * 8, 3 * 8 }
    },

    [OBSTACLE_BIRD] = {
        .sprites = {
            { BIRD_0 },
            { BIRD_1 }
        },
        .bounds = { 2 * 8, 2 * 8 }
    }
};

// Definition of obstacle
typedef struct {
    // Active flag
    int active;
    
    // Scored flag
    int scored;
	
    // Position of dinosaur
    Vector2 position;
	
    // Type of obstacle
    ObstacleType type;
    
    // Previous frame state
    Vector2 oldPosition;
    Sprite* oldSprite;
} Obstacle;

// Game state
enum {
    GAME_READY,
    GAME_RUN,
    GAME_PAUSE,
    GAME_STATISTIC
} GameState = GAME_READY;

/* Input and callbacks */

// Popup duration
#define POPUP_DURATION 20

// Popup height
#define POPUP_HEIGHT 64

// Current popup priority
volatile int PopupPrio;

// Popup timer
static uint32_t PopupTimer;

// Shows popup, higher prio doesn't get overridden
void ShowPopup(uint32_t time, int prio, const char* fmt, ...) {
    if(prio < PopupPrio) return;
    PopupPrio = prio;
    
    va_list args;
    va_start(args, fmt);
    
    vLcdPrintf(0, POPUP_HEIGHT, COLOR_ORANGE, COLOR_WHITE, fmt, args);
    PopupTimer = time;
    
    va_end(args);
}

// Clears popup
void ClearPopup() {
    LcdPrintf(0, POPUP_HEIGHT, COLOR_WHITE, COLOR_WHITE, "");
    PopupPrio = 0;
}

// Input hooks
volatile int StartButtonPoll; // INT0
volatile int PauseButtonPoll; // KEY1
volatile int JumpButtonPoll;  // KEY2

volatile int JoystickCenterPoll;
volatile int JoystickDownPoll;
volatile int JoystickUpPoll;
volatile int JoystickLeftPoll;
volatile int JoystickRightPoll;

// Input callbacks
void StartButtonCallback(uint32_t ticks) {
    (void)ticks;
    StartButtonPoll = 1;
}
void PauseButtonCallback(uint32_t ticks) {
    (void)ticks;
    PauseButtonPoll = 1;
}
void JumpButtonCallback(uint32_t ticks) {
    (void)ticks;
    JumpButtonPoll = 1;
}

// Joystick press callbacks
void CallbackCenter(uint32_t ticks) {
    (void)ticks;
    JoystickCenterPoll = 1;
}
void CallbackDown(uint32_t ticks) {
    (void)ticks;
    JoystickDownPoll = 1;
}
void CallbackUp(uint32_t ticks) {
    (void)ticks;
    JoystickUpPoll = 1;
}
void CallbackLeft(uint32_t ticks) {
    (void)ticks;
    JoystickLeftPoll = 1;
}
void CallbackRight(uint32_t ticks) {
    (void)ticks;
    JoystickRightPoll = 1;
}

// Joystick release callbacks
void CallbackCenterRelease(uint32_t ticks) {
    (void)ticks;
    JoystickCenterPoll = 0;
}
void CallbackDownRelease(uint32_t ticks) {
    (void)ticks;
    JoystickDownPoll = 0;
}
void CallbackUpRelease(uint32_t ticks) {
    (void)ticks;
    JoystickUpPoll = 0;
}
void CallbackLeftRelease(uint32_t ticks) {
    (void)ticks;
    JoystickLeftPoll = 0;
}
void CallbackRightRelease(uint32_t ticks) {
    (void)ticks;
    JoystickRightPoll = 0;
}

// Game tick time
#define GAME_TICK_TIME 16  // 16  ms per frame (approx. 60 FPS)

// Some game variables updated by the ADC have to be defined here

// Game ground speed
volatile int GroundSpeed;

// Minimum ground speed
#define MIN_GROUND_SPEED 1

// Maximum ground speed
#define MAX_GROUND_SPEED 5

// Dinosaur jump velocity
volatile int JumpVelocity;

// Minimum dinosaur jump velocity
#define MIN_JUMP_VELOCITY 5

// Maximum dinosaur jump velocity
#define MAX_JUMP_VELOCITY 10

// Dinosaur gravity
volatile int Gravity;

// Minimum gravity
#define MIN_GRAVITY 5

// Maximum gravity
#define MAX_GRAVITY 1

// Timer 0 callback: handles ADC conversions
void TimerCallback0(void) {
    AdcStartConversion();
    
    // Read previous result
    GroundSpeed = Map(
        ADC_MIN, ADC_MAX,
        MIN_GROUND_SPEED, MAX_GROUND_SPEED,
        AdcResult
    );
    JumpVelocity = Map(
        ADC_MIN, ADC_MAX,
        MIN_JUMP_VELOCITY, MAX_JUMP_VELOCITY,
        AdcResult
    );
    Gravity = Map(
        ADC_MIN, ADC_MAX,
        MIN_GRAVITY, MAX_GRAVITY,
        AdcResult
    );
}

// Global clock value (in ms)
uint32_t ClockTime;

// Timeout flag
volatile int TimeOut;

// Game time (in ms)
#define MAX_GAME_TIME (10 * 1000)

// Clock tick
#define CLOCK_TICK 100 // enough to count seconds

// Timer 2 callback: handles timeout
void TimerCallback2(void) {
    if(GameState != GAME_RUN || TimeOut) return;
    
    // Count down
    if(ClockTime == 0) TimeOut = 1;
    else               ClockTime -= CLOCK_TICK;
}

// Cooldown for extra time button
#define EXTRA_TIME_COOLDOWN 50

// Total extra time added during session
static uint32_t ExtraTime = 0;

// Crude debouncing via cooldown for extra time button
static uint32_t ExtraTimeTimer = 0;

// Extra time button callback: adds extra time
void TouchExtratimeCallback(void) {
    if(GameState != GAME_RUN || TimeOut) return;
    if(ExtraTimeTimer != 0) return;
    
    ExtraTimeTimer = EXTRA_TIME_COOLDOWN;
    ClockTime += MAX_GAME_TIME;
    ExtraTime += MAX_GAME_TIME;
    ShowPopup(POPUP_DURATION, 1,
        "         Tempo extra!         "
    );
}

// Flag for statistics screen
volatile int StatisticPoll;

// Statistics button callback: goes to statistics screen
void TouchStatisticCallback(void) {
    if(GameState != GAME_RUN || TimeOut) return;
    
    StatisticPoll = 1;
}

/* Game status */

// Current game tick
volatile int GameTick;

// Game score
volatile static int GameScore = 0;

// Record of game score
volatile static int GameScoreRecord = 0;

// Game score multiplier
volatile static int GameMultiplier = 1;

// Maximum game score multiplier
#define MAX_MULTIPLIER 3

/* Game function handlers */

// Flag for GameReady() and GameStats(), signals screen was drawn
volatile int FixedScreenDrawn;

// Ready state handler
void GameReady() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Gioco pronto");
    
    if(FixedScreenDrawn) return;
    FixedScreenDrawn = 1;
    
	// Play theme song
	DacSetSequence(Monty_On_The_Run);
	
    // Draw title screen
    LcdClear(COLOR_WHITE);

    LcdPrintf(0, 64, COLOR_RED, COLOR_WHITE, "    Dino e gli pterodattili   ");
    LcdRectangle(16, 48, MAX_X - 32, 96, COLOR_BLACK, COLOR_WHITE);

    // Draw dinosaur
    LcdPutSprite(
        DINO_IDLE,
        45, 114,
        COLOR_BLACK, COLOR_WHITE
    );

    // Draw pterodactyl
    LcdPutSprite(
        BIRD_0,
        MAX_X - 75, 90,
        COLOR_BLACK, COLOR_WHITE
    );
    
    LcdPrintf(0, 192, COLOR_BLACK, COLOR_WHITE, "   - INT0 - Inizia gioco");
    LcdPrintf(0, 192 + 16, COLOR_BLACK, COLOR_WHITE, "   - KEY2 - Salta");
    LcdPrintf(0, 192 + 32, COLOR_BLACK, COLOR_WHITE, "   - KEY1 - Pausa");
}

// Our friendly dinosaur
Dinosaur Dino;

// Dino's horizontal position
#define DINO_HORIZONTAL_POSITION 40

// Number of obstacles
#define NUM_OBSTACLES 8

// Minimum ticks between obstacles
#define OBSTACLE_TIME 50

// Chance of obstacle at tick (%)
#define OBSTACLE_CHANCE 50

// Minimum bird height
#define BIRD_MIN_Y 0

// Maximum bird height
#define BIRD_MAX_Y 50

// Time to mourn when Dino dies
#define DEAD_TIME 60

// The obstacles Dino has to face
Obstacle Obstacles[NUM_OBSTACLES];

// Ground vertical position (from MIN_Y)
#define GROUND_POSITION 120

// Dinosaur max height
#define DINO_MAX_HEIGHT 120

// Minimum / maximum speed
#define MIN_TACH_SPEED 25
#define MAX_TACH_SPEED 180

// Death messages
//                         "                              "
#define TIMER_DEATH_CAUSE  "    Hai esaurito il tempo!    "
#define BIRD_DEATH_CAUSE   "Hai colpito uno pterodattilo! "
#define CACTUS_DEATH_CAUSE " Ti sei punto con un cactus!  "

// Bird message
#define BIRD_BONUS_POPUP   "     Bonus pterodattilo!      "

// Base points given by cactus
#define CACTUS_POINTS 10

// Base points given by bird, 10 to adhere to given specs
// Note: the game is a lot more fun if birds give bonus points
//       (as they require more skilled, high jumps)
#define BIRD_POINTS 10

// Minimum ticks between special events
#define SPECIAL_EVENT_PERIOD 50

// Length of special event
#define SPECIAL_EVENT_TIME 50

// Special event chance at tick (%)
#define SPECIAL_EVENT_CHANCE 25

// Draws the game UI
void GameRunUI() {
    uint32_t speed = Map(
        ADC_MIN, ADC_MAX,
        MIN_TACH_SPEED, MAX_TACH_SPEED,
        AdcResult
    );
    
    if(Dino.state == DINOSAUR_DEAD) {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, 
            "Stecchito...\tPunti: %d\t",
            GameScore
        );
    }
    else if(speed > MAX_TACH_SPEED - 10) {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, 
            "Troppo forte!\tPunti: %d\t",
            GameScore
        );
    } else if (speed < MIN_TACH_SPEED + 10) {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE,
            "Tartaruga...\tPunti: %d\t",
            GameScore
        );
    } else {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE,
            "%d km/h\t\tPunti: %d\t",
            speed,
            GameScore
        );
    }
        
    LcdPrintf(0, 16, COLOR_BLACK, COLOR_WHITE,
        "Tempo: %d.%d s\tMulti: %dx",
        ClockTime / 1000,
        (ClockTime % 1000) / 100,
        GameMultiplier
    );
    
    #ifdef DEBUG_MODE
    LcdPrintf(0, 32, COLOR_BLACK, COLOR_WHITE,
        "X: %d, Y: %d, DY: %d",
        Dino.position.x,
        Dino.position.y,
        Dino.verticalVelocity
    );
    #endif
    
    // Touch panel buttons
    TouchButton(
        8, 236,
        104, 64,
        "Tempo Extra",
        COLOR_BLACK, COLOR_WHITE,
        TouchExtratimeCallback
    );
    TouchButton(
        128, 236,
        104, 64,
        "Statistiche",
        COLOR_BLACK, COLOR_WHITE,
        TouchStatisticCallback
    );
}

// Drawing helper which clears the previous sprite
void PutSpriteClearing(
    Sprite* newSprite, Vector2 newPosition,
    Sprite* oldSprite, Vector2 oldPosition,
    color fg, color bg
) {
    // clear old sprite
    LcdPutSprite(
        oldSprite->u, oldSprite->v,
        oldSprite->w, oldSprite->h,
        oldPosition.x,
         oldPosition.y,
         bg, bg
    );
    
    // put new sprite
    LcdPutSprite(
        newSprite->u, newSprite->v,
        newSprite->w, newSprite->h,
        newPosition.x,
        newPosition.y,
        fg, bg
    );
}

// Debug helper to show hitboxes
void DebugCollider(
    Vector2 position,
    Vector2 bounds,
    color col
) {
    #ifdef DEBUG_MODE
    int i, j;
    
    for(i = position.x; i < position.x + bounds.x; i++) {
        for(j = position.y; j < position.y + bounds.y; j++) {
            LcdSetPoint(i, j, col);
        }
    }
    #endif
}

// Collision detection helper
int Collided(
    Vector2 aPosition, Vector2 aBounds,
    Vector2 bPosition, Vector2 bBounds
) {
    return
        aPosition.x < bPosition.x + bBounds.x &&
        aPosition.x + aBounds.x > bPosition.x &&
        aPosition.y < bPosition.y + bBounds.y &&
        aPosition.y + aBounds.y > bPosition.y;
}

// Helper to get position on ground
Vector2 PositionOnGround(Vector2 position){
    position.y = MAX_Y - position.y;
    return position;
}

// Input block for the run state handler
struct {
    int jumped;
} GameRunInput;

// Typedef for special events type
typedef enum {
    SPECIAL_CENTER,
    SPECIAL_UP,
    SPECIAL_DOWN,
    SPECIAL_LEFT,
    SPECIAL_RIGHT,
    SPECIAL_NONE  // doubles as count
} SpecialEventType;

// Current special event
SpecialEventType CurrentSpecial = SPECIAL_NONE;

// Gets special event display string
const char* SpecialString(SpecialEventType event) {
    switch(event) {
        case SPECIAL_CENTER: return "CENTRO";
        case SPECIAL_UP:     return "SU";
        case SPECIAL_DOWN:   return "GIU";
        case SPECIAL_LEFT:   return "SINISTRA";
        case SPECIAL_RIGHT:  return "DESTRA";
        default:             return "";
    }
}

// Checks whether special event was completed
int SpecialDone(SpecialEventType event) {
    // event to poll map
    int polls[] = {
        JoystickCenterPoll,
        JoystickUpPoll,
        JoystickDownPoll,
        JoystickLeftPoll,
        JoystickRightPoll
    };

    // check only for desired poll
    int i;
    for(i = 0; i < SPECIAL_NONE; i++) {
        if(polls[i])
            return (i == event) ? 1 : -1;
    }

    return 0;
}

// Updates game score record
void GameRecord() {
    if(GameScore > GameScoreRecord)
        GameScoreRecord = GameScore;
}

// Full cleanup on game reset, called by SVC,
// Likely far too strict but best keep it safe
void GameReset() {
    // Clear screen
    LcdClear(COLOR_WHITE);
    ClearPopup();

    // Set Dino to idle
    Dino.state = DINO_IDLE;
    GameRunInput.jumped = 0;

    // Deactivate all obstacles
    int i;
    for(i = 0; i < NUM_OBSTACLES; i++) {
        Obstacles[i].active = 0;
        Obstacles[i].scored = 0;
    }

    // Reset clock
    ClockTime = MAX_GAME_TIME;
    TimeOut = 0;
    ExtraTimeTimer = 0;

    // Reset score
    GameScore = 0;
    GameMultiplier = 1;

    // Reset special event
    CurrentSpecial = SPECIAL_NONE;

    // Reset game timers and state
    GameTick = 0;
    PopupPrio = 0;

    // Clear pending input events
    StartButtonPoll = 0;
    StatisticPoll = 0;
    JoystickCenterPoll = 0;
    JoystickUpPoll = 0;
    JoystickDownPoll = 0;
    JoystickLeftPoll = 0;
    JoystickRightPoll = 0;

    // Set game back to READY
    GameState = GAME_READY;
}

// Makes SVC call for game reset
void GameResetCall() {
    __asm("svc 0");
}
    
// Death variables
static uint32_t DeadTimer = 0;
static const char* DeathCause = 0;

// Kills Dino
void KillDinosaur(const char* cause) {
	DeadTimer = DEAD_TIME;
	DeathCause = cause;
	Dino.state = DINOSAUR_DEAD;
	
	DacSequenceStop();
	DacSoundEffect(Dead_Effect);
}

// Run state handler
void GameRun() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Gioco in esecuzione");
    
	// Play music
	if(Dino.state != DINOSAUR_DEAD) DacSetSequence(The_M_U_L_E);
	
    // Draw UI
    GameRunUI();

    // Handle popups
    if(PopupTimer) {
        PopupTimer--;
        
        if(PopupTimer == 0) {
            ClearPopup();
        }
    }

    // Handle special events
    static uint32_t specialTimer = 0;
    if((CurrentSpecial == SPECIAL_NONE)
    && (GameTick % SPECIAL_EVENT_PERIOD == 0)
    && (Random() % 100 <= SPECIAL_EVENT_CHANCE)) {
        // Got a new special event
        CurrentSpecial = Random() % SPECIAL_NONE;
        specialTimer = SPECIAL_EVENT_TIME;
        
        // Show popup
        ShowPopup(SPECIAL_EVENT_TIME, 2, "Premi il joystick %s!", SpecialString(CurrentSpecial));
    }
    if(CurrentSpecial != SPECIAL_NONE) {
        // Check special
        int ret = SpecialDone(CurrentSpecial);
        switch(ret) {
            case 1:
				DacSoundEffect(Bonus_Effect);
				
                GameMultiplier++;
                if(GameMultiplier > MAX_MULTIPLIER) GameMultiplier = MAX_MULTIPLIER;
                CurrentSpecial = SPECIAL_NONE;
                ClearPopup();
                break;
                
            case -1:
                GameMultiplier = 1;
                CurrentSpecial = SPECIAL_NONE;
                ClearPopup();
                break;
                
            default:
                break;
        }
        
        specialTimer--;
        
        if(specialTimer == 0) {
            CurrentSpecial = SPECIAL_NONE;
        }
    }
    
    // If timeout, same as dead
    if(TimeOut && Dino.state != DINOSAUR_DEAD) {
		KillDinosaur(TIMER_DEATH_CAUSE);
    }
    
    // If dead, show death screen
    if(Dino.state == DINOSAUR_DEAD) {
        LcdPutSprite(
            DINO_BAMBOOZLED,
            Dino.position.x,
            MAX_Y - Dino.position.y,
            COLOR_BLACK, COLOR_WHITE
        );
        
        // Show death cause
        LcdPrintf(0, POPUP_HEIGHT, COLOR_RED, COLOR_WHITE,
            "%s", DeathCause
        );
        
        DeadTimer--;
        if(DeadTimer == 0) {
            GameResetCall();
        }
        
        return;
    }
    
    // Update Dino
    {
        if(Dino.state == DINOSAUR_IDLE) {
            Dino.state = DINOSAUR_RUNNING;
                
            Dino.position.y = GROUND_POSITION;
            Dino.position.x = DINO_HORIZONTAL_POSITION;
            Dino.verticalVelocity = 0;
            Dino.airborneState = 2; // Double jump!
            
            Dino.oldPosition = Dino.position;
            Dino.oldSprite = &DinosaurDataTable[DINOSAUR_IDLE].sprites[0];
        }
        
        // Jump
        static int gravityTick = 0;
        if(GameRunInput.jumped && Dino.airborneState) {
            Dino.verticalVelocity = JumpVelocity;
            Dino.airborneState--;
            gravityTick = 0;
			
			DacSoundEffect(Jump_Effect);
        }

        // Integrate velocity
        Dino.position.y += Dino.verticalVelocity;

        // Apply gravity
        if((gravityTick % Gravity) == 0) Dino.verticalVelocity -= 1;
        gravityTick++;

        // Ground collision
        if(Dino.position.y <= GROUND_POSITION) {
            Dino.position.y = GROUND_POSITION;
            Dino.verticalVelocity = 0;
            Dino.airborneState = 2;
        }
        
        // Sky collision
        if(Dino.position.y >= GROUND_POSITION + DINO_MAX_HEIGHT) {
            Dino.position.y = GROUND_POSITION + DINO_MAX_HEIGHT;
        }
    }
    
    // Update obstacles
    {
        static int lastUpdate = 0;
        if(lastUpdate > 0) lastUpdate--;
        
        int i;
        for(i = 0; i < NUM_OBSTACLES; i++) {
            Obstacle* ob = &Obstacles[i];
            
            if(ob->active) {
                // Update position
                ob->position.x -= GroundSpeed;
                
                // When off the screen
                if(ob->position.x < -3 * 8) {
                    // Deactivate
                    ob->active = 0;
                    ob->scored = 0;
                    continue;
                }
                
                // Get sprite
                SpriteData* data = &ObstacleDataTable[ob->type];
                Sprite* sprite = &data->sprites[GameTick % 2];
                
                // Draw sprite
                DebugCollider(PositionOnGround(ob->position), data->bounds, COLOR_RED);
                PutSpriteClearing(
                    sprite, PositionOnGround(ob->position),
                    ob->oldSprite, PositionOnGround(ob->oldPosition),
                    COLOR_BLACK, COLOR_WHITE
                );
                
                // Do collision
                if(Collided(
                    Dino.position, DinosaurDataTable[Dino.state].bounds,
                    ob->position,  data->bounds
                )) {
                    // Dino is dead by obstacle
                    KillDinosaur(ob->type == OBSTACLE_BIRD ?
                        BIRD_DEATH_CAUSE : CACTUS_DEATH_CAUSE);
                }
                
                // After jump
                if(!ob->scored
                && ob->position.x + ObstacleDataTable[ob->type].bounds.x < Dino.position.x
                && ob->position.y < Dino.position.y) {
                    // Add score
                    GameScore += GameMultiplier
                        * (ob->type == OBSTACLE_BIRD ? BIRD_POINTS : CACTUS_POINTS);

                    ob->scored = 1;

                    if(ob->type == OBSTACLE_BIRD)
                        ShowPopup(POPUP_DURATION, 1, BIRD_BONUS_POPUP);
                }
                
                // Update last frame state
                ob->oldPosition = ob->position;
                ob->oldSprite = sprite;
            } else {
                // Chance to spawn
                if(lastUpdate != 0) continue;
                if(Random() % 100 >= OBSTACLE_CHANCE) continue;
                
                lastUpdate = OBSTACLE_TIME;
                
                // Spawn obstacle
                ob->active = 1;
                ob->scored = 0;
                
                // Force more birds to appear
                int bird = (Random() % 100 > 20);
                if(bird) ob->type = OBSTACLE_BIRD;
                else ob->type = Random() % NUM_OBSTACLE_TYPES;
                
                // Birds fly
                int dy = 0;
                if(ob->type == OBSTACLE_BIRD) dy =
                    Random() % (BIRD_MAX_Y - BIRD_MIN_Y) + BIRD_MIN_Y;
                
                ob->position.x = MAX_X;
                ob->position.y = GROUND_POSITION + dy;
                ob->oldPosition = ob->position;
                ob->oldSprite = &ObstacleDataTable[ob->type].sprites[0];
            }
        }
    }
    
    // Draw Dino
    {
        // Get sprite
        static int dinoTick = 0;
        if(Dino.airborneState == 2) dinoTick++;
			
        SpriteData* data = &DinosaurDataTable[Dino.state];
        Sprite* sprite = &data->sprites[dinoTick % 2];

        // Draw sprite
        DebugCollider(PositionOnGround(Dino.position), data->bounds, COLOR_BLUE);
        PutSpriteClearing(
            sprite, PositionOnGround(Dino.position),
            Dino.oldSprite, PositionOnGround(Dino.oldPosition),
            COLOR_BLACK, COLOR_WHITE
        );
        
        // Update last frame state
        Dino.oldPosition = Dino.position;
        Dino.oldSprite = sprite;
    }
    
    // Draw ground
    {
        // Get sprite
        Sprite ground = { GROUND };
				
        // Ground scroll offset
        int tileWidth = ground.w * 8;
        static int groundDx = 0;
        groundDx = (groundDx - GroundSpeed) % tileWidth;

        int i;
        for(i = 0; i <= MAX_X / tileWidth + 1; i++) {
            LcdPutSprite(
                ground.u, ground.v, ground.w, ground.h,
                i * tileWidth + groundDx,
                MAX_Y - GROUND_POSITION + 3 * 8,
                COLOR_BLACK, COLOR_WHITE
            );
        }
    }
}

// Pause state handler
void GamePause() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Gioco in pausa");
}

// Statistic screen handler
void GameStats() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Schermata statistiche");
    
    if(FixedScreenDrawn) return;
    FixedScreenDrawn = 1;
    
	// Play results theme
	DacSetSequence(Commando_High_Score);
	
    // Draw stats screen
    LcdClear(COLOR_WHITE);

    LcdPrintf(0, 64, COLOR_RED, COLOR_WHITE, "          Statistiche         ");
    LcdPrintf(16 + 8, 64 + 32, COLOR_BLACK, COLOR_WHITE, "Record: %d", GameScoreRecord);
    LcdPrintf(16 + 8, 64 + 48, COLOR_BLACK, COLOR_WHITE, "Tempo extra: %d.%d",
        ExtraTime / 1000,
        (ExtraTime % 1000) / 100
    );
    LcdRectangle(16, 48, MAX_X - 32, 128, COLOR_BLACK, COLOR_WHITE);

    
    LcdPrintf(0, 192, COLOR_BLACK, COLOR_WHITE, "   - INT0 - Riprendi");
    LcdPrintf(0, 192 + 16, COLOR_BLACK, COLOR_WHITE, "   - KEY2 - Salta");
    LcdPrintf(0, 192 + 32, COLOR_BLACK, COLOR_WHITE, "   - KEY1 - Pausa");
}

/* Main game tick callback */

// Signals to render at a new tick
volatile int GameTickReady = 0;

// Timer 1 callback: handles game tick
void TimerCallback1(void) {
    // do an actual game tick, but not here
    GameTick++;
    
    // alert main()
    GameTickReady = 1;
}

// Main program entry point
int main(void) {
    SystemInit();         // System initialization
    LedInit();            // Led initialization
    ButtonInit();         // Button initialization
    JoystickInit();       // Joystick initialization
    RitInit(RIT_PERIOD);  // Repetitive timer initialization
    RitEnable();
    LcdInit();            // LCD initialization
    AdcInit();            // ADC initialization
    TouchInit();          // Touch panel initialization
   	DacInit();            // DAC initialization

    // Setup LCD and touch panel
    LcdClear(COLOR_WHITE);
    TouchCalibrate();
    LcdClear(COLOR_WHITE);

    // Setup timer 0
    TimerInit(
        0,
        10 * 1000, // enough for ADC readings
        TIMER_REPEAT,
        TimerCallback0
    );
    TimerEnable(0);
    
    // Setup timer 1
    TimerInit(
        1,
        GAME_TICK_TIME * 1000,
        TIMER_REPEAT,
        TimerCallback1
    );
    TimerEnable(1);
    
    // Setup timer 2
    TimerInit(
        2,
        CLOCK_TICK * 1000,
        TIMER_REPEAT,
        TimerCallback2
    );
    TimerEnable(2);

	// Setup timer 3 for DAC audio
	TimerInit(
		3,
		(1000 * 1000) / DAC_SAMPLE_RATE,
		TIMER_REPEAT,
		DacSequenceCallback
	);
    TimerEnable(3);

    // Setup button callbacks
    RitSetInputCallback(StartButtonCallback, BUTTON_INT0, INPUT_PRESS);
    RitSetInputCallback(PauseButtonCallback, BUTTON_KEY1, INPUT_PRESS);
    RitSetInputCallback(JumpButtonCallback,  BUTTON_KEY2, INPUT_PRESS);
        
    // Setup joystick press
    RitSetInputCallback(CallbackCenter, JOYSTICK_SELECT, INPUT_PRESS);
    RitSetInputCallback(CallbackUp,     JOYSTICK_UP,     INPUT_PRESS);
    RitSetInputCallback(CallbackDown,   JOYSTICK_DOWN,   INPUT_PRESS);
    RitSetInputCallback(CallbackLeft,   JOYSTICK_LEFT,   INPUT_PRESS);
    RitSetInputCallback(CallbackRight,  JOYSTICK_RIGHT,  INPUT_PRESS);

    // Setup joystick release
    RitSetInputCallback(CallbackCenterRelease, JOYSTICK_SELECT, INPUT_RELEASE);
    RitSetInputCallback(CallbackUpRelease,     JOYSTICK_UP,     INPUT_RELEASE);
    RitSetInputCallback(CallbackDownRelease,   JOYSTICK_DOWN,   INPUT_RELEASE);
    RitSetInputCallback(CallbackLeftRelease,   JOYSTICK_LEFT,   INPUT_RELEASE);
    RitSetInputCallback(CallbackRightRelease,  JOYSTICK_RIGHT,  INPUT_RELEASE);
    
    // First reset, just to be safe
    GameResetCall();
    
    // Set power-down mode
    LPC_SC->PCON |= 0x1;
    LPC_SC->PCON &= ~(0x2);
    
    // Enter game loop
    while (1) {
            // Wait for tick ready flag
            while(!GameTickReady) __asm("wfi");
            GameTickReady = 0;
            
            // Poll jump button
            if(JumpButtonPoll) GameRunInput.jumped = 1;
            else               GameRunInput.jumped = 0;
            JumpButtonPoll = 0;
            
            // Poll start button
            if(StartButtonPoll
            && (GameState == GAME_READY || GameState == GAME_STATISTIC)) {
                GameState = GAME_RUN;
                LcdClear(COLOR_WHITE);
            }
            StartButtonPoll = 0;
            
            // Poll pause button
            if(PauseButtonPoll && GameState != GAME_READY) {
                    if(GameState == GAME_RUN)        GameState = GAME_PAUSE;
                    else if(GameState == GAME_PAUSE) GameState = GAME_RUN;
            }
            PauseButtonPoll = 0;
            
            // Debounce extra time button
            if(ExtraTimeTimer > 0) ExtraTimeTimer--;
            
            // Poll statistic button
            if(StatisticPoll && GameState == GAME_RUN) {
                GameState = GAME_STATISTIC;
            }
            StatisticPoll = 0;
            
            // Update screen drawn flag
            if(GameState != GAME_READY && GameState != GAME_STATISTIC) {
                FixedScreenDrawn = 0;
            }
            
            switch(GameState) {
                    case GAME_READY:     GameReady(); break;
                    case GAME_RUN:       GameRun();   break;
                    case GAME_PAUSE:     GamePause(); break;
                    case GAME_STATISTIC: GameStats(); break;
                    
                    default: break;
            }
    }
}
