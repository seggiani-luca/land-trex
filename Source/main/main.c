#include "LPC17xx.h"
#include "led.h"
#include "button.h"
#include "timer.h"
#include "rit.h"
#include "joystick.h"
#include "lcd.h"
#include "adc.h"

#ifdef SIMULATOR
extern uint8_t ScaleFlag;
#endif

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
	
    // Position of dinosaur
    Vector2 position;
	
		// Type of obstacle
		ObstacleType type;
	    
		// Previous frame state
		Vector2 oldPosition;
		Sprite* oldSprite;
} Obstacle;

/* Input and callbacks */

// Input hooks
volatile int StartButtonPoll; // INT0
volatile int PauseButtonPoll; // KEY1
volatile int JumpButtonPoll;  // KEY2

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

/* Game status */

// Current game tick
volatile int GameTick;

// Game score
volatile static int gameScore = 0;

// Game score multiplier
volatile static int gameMultiplier = 1;

// Game state
enum {
    GAME_READY,
    GAME_RUN,
    GAME_PAUSE
} GameState = GAME_READY;

/* Game function handlers */

// Ready state handler
void GameReady() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Gioco pronto"); 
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
#define DEAD_TIME 100

// The obstacles Dino has to face
Obstacle Obstacles[NUM_OBSTACLES];

// Ground vertical position (from MIN_Y)
#define GROUND_POSITION 100

// Minimum / maximum speed
#define MIN_TACH_SPEED 25
#define MAX_TACH_SPEED 180

// Draws the game UI
void GameRunUI() {
    uint32_t speed = Map(
        ADC_MIN, ADC_MAX,
        MIN_TACH_SPEED, MAX_TACH_SPEED,
        AdcResult
    );
    
    if(speed > MAX_TACH_SPEED - 10) {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, "Troppo forte!\tPunti: %d\t", gameScore);
    } else if (speed < MIN_TACH_SPEED + 10) {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, "Tartaruga...\tPunti: %d\t", gameScore);
    } else {
        LcdPrintf(0, 0, COLOR_BLACK, COLOR_WHITE, "%d km/h\t\tPunti: %d\t", speed, gameScore);
    }
        
    LcdPrintf(0, 16, COLOR_BLACK, COLOR_WHITE, "\t\t\tMulti: %dx", gameMultiplier);
        LcdPrintf(0, 32, COLOR_BLACK, COLOR_WHITE, "X: %d, Y: %d, DY: %d", Dino.position.x, Dino.position.y, Dino.verticalVelocity);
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

// Full cleanup on game reset
void GameReset() {
    LcdClear(COLOR_WHITE);
    
    Dino.state = DINO_IDLE;
    
    int i;
    for(i = 0; i < NUM_OBSTACLES; i++) {
        Obstacles[i].active = 0;
    }
}

// Run state handler
void GameRun() {
    LcdPrintf(0, MAX_Y - 16, COLOR_BLACK, COLOR_WHITE, "Gioco in esecuzione");
    
    // Draw UI
    GameRunUI();
    
    // If dead, wait there
    static int deadTimer = 0;
    
    if(Dino.state == DINOSAUR_DEAD) {
        LcdPutSprite(
            DINO_BAMBOOZLED,
            Dino.position.x,
            MAX_Y - Dino.position.y,
            COLOR_BLACK, COLOR_WHITE
        );
        
        deadTimer--;
        if(deadTimer == 0) {
            GameReset();
            GameState = GAME_READY;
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
                if(ob->position.x < -3 * 8) ob->active = 0;
                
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
                    deadTimer = DEAD_TIME;
                    Dino.state = DINOSAUR_DEAD;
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
                ob->type = Random() % NUM_OBSTACLE_TYPES;
                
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
    
    // Setup LCD
    LcdClear(COLOR_WHITE);

    // Setup timer 0
    TimerInit(
        0,
        10, // enough for ADC readings
        TIMER_REPEAT,
        TimerCallback0
    );
    TimerEnable(0);
    
    // Setup timer 1
    TimerInit(
        1,
        GAME_TICK_TIME,
        TIMER_REPEAT,
        TimerCallback1
    );
    TimerEnable(1);
    
    // Setup button callbacks
    RitSetInputCallback(StartButtonCallback, BUTTON_INT0, INPUT_PRESS);
    RitSetInputCallback(PauseButtonCallback, BUTTON_KEY1, INPUT_PRESS);
    RitSetInputCallback(JumpButtonCallback,  BUTTON_KEY2, INPUT_PRESS);
    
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
            if(StartButtonPoll && GameState == GAME_READY) {
                    GameState = GAME_RUN;
            }
            StartButtonPoll = 0;
            
            // Poll pause button
            if(PauseButtonPoll && GameState != GAME_READY) {
                    if(GameState == GAME_RUN)        GameState = GAME_PAUSE;
                    else if(GameState == GAME_PAUSE) GameState = GAME_RUN;
            }
            PauseButtonPoll = 0;
            
            switch(GameState) {
                    case GAME_READY: GameReady(); break;
                    case GAME_RUN:   GameRun();   break;
                    case GAME_PAUSE: GamePause(); break;
                    
                    default: break;
            }
    }
}
