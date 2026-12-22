# 1 "Source/lcd/lcd_lib.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 404 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "Source/lcd/lcd_lib.c" 2
# 1 "Source/lcd\\lcd.h" 1



# 1 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h" 1
# 41 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h"
typedef enum IRQn
{

  Reset_IRQn = -15,
  NonMaskableInt_IRQn = -14,
  HardFault_IRQn = -13,
  MemoryManagement_IRQn = -12,
  BusFault_IRQn = -11,
  UsageFault_IRQn = -10,
  SVCall_IRQn = -5,
  DebugMonitor_IRQn = -4,
  PendSV_IRQn = -2,
  SysTick_IRQn = -1,


  WDT_IRQn = 0,
  TIMER0_IRQn = 1,
  TIMER1_IRQn = 2,
  TIMER2_IRQn = 3,
  TIMER3_IRQn = 4,
  UART0_IRQn = 5,
  UART1_IRQn = 6,
  UART2_IRQn = 7,
  UART3_IRQn = 8,
  PWM1_IRQn = 9,
  I2C0_IRQn = 10,
  I2C1_IRQn = 11,
  I2C2_IRQn = 12,
  SPI_IRQn = 13,
  SSP0_IRQn = 14,
  SSP1_IRQn = 15,
  PLL0_IRQn = 16,
  RTC_IRQn = 17,
  EINT0_IRQn = 18,
  EINT1_IRQn = 19,
  EINT2_IRQn = 20,
  EINT3_IRQn = 21,
  ADC_IRQn = 22,
  BOD_IRQn = 23,
  USB_IRQn = 24,
  CAN_IRQn = 25,
  DMA_IRQn = 26,
  I2S_IRQn = 27,
  ENET_IRQn = 28,
  RIT_IRQn = 29,
  MCPWM_IRQn = 30,
  QEI_IRQn = 31,
  PLL1_IRQn = 32,
  USBActivity_IRQn = 33,
  CANActivity_IRQn = 34,
} IRQn_Type;
# 106 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h"
# 1 "./Source/bsp/cmsis_core\\core_cm3.h" 1
# 29 "./Source/bsp/cmsis_core\\core_cm3.h" 3





# 1 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdint.h" 1 3
# 56 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdint.h" 3
typedef signed char int8_t;
typedef signed short int int16_t;
typedef signed int int32_t;
typedef signed long long int int64_t;


typedef unsigned char uint8_t;
typedef unsigned short int uint16_t;
typedef unsigned int uint32_t;
typedef unsigned long long int uint64_t;





typedef signed char int_least8_t;
typedef signed short int int_least16_t;
typedef signed int int_least32_t;
typedef signed long long int int_least64_t;


typedef unsigned char uint_least8_t;
typedef unsigned short int uint_least16_t;
typedef unsigned int uint_least32_t;
typedef unsigned long long int uint_least64_t;




typedef signed int int_fast8_t;
typedef signed int int_fast16_t;
typedef signed int int_fast32_t;
typedef signed long long int int_fast64_t;


typedef unsigned int uint_fast8_t;
typedef unsigned int uint_fast16_t;
typedef unsigned int uint_fast32_t;
typedef unsigned long long int uint_fast64_t;






typedef signed int intptr_t;
typedef unsigned int uintptr_t;



typedef signed long long intmax_t;
typedef unsigned long long uintmax_t;
# 35 "./Source/bsp/cmsis_core\\core_cm3.h" 2 3
# 63 "./Source/bsp/cmsis_core\\core_cm3.h" 3
# 1 "./Source/bsp/cmsis_core\\cmsis_version.h" 1 3
# 29 "./Source/bsp/cmsis_core\\cmsis_version.h" 3
# 64 "./Source/bsp/cmsis_core\\core_cm3.h" 2 3
# 115 "./Source/bsp/cmsis_core\\core_cm3.h" 3
# 1 "./Source/bsp/cmsis_core\\cmsis_compiler.h" 1 3
# 47 "./Source/bsp/cmsis_core\\cmsis_compiler.h" 3
# 1 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 1 3
# 31 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
# 64 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wpacked"

  struct __attribute__((packed)) T_UINT32 { uint32_t v; };
#pragma clang diagnostic pop



#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wpacked"

  struct __attribute__((packed, aligned(1))) T_UINT16_WRITE { uint16_t v; };
#pragma clang diagnostic pop



#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wpacked"

  struct __attribute__((packed, aligned(1))) T_UINT16_READ { uint16_t v; };
#pragma clang diagnostic pop



#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wpacked"

  struct __attribute__((packed, aligned(1))) T_UINT32_WRITE { uint32_t v; };
#pragma clang diagnostic pop



#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wpacked"

  struct __attribute__((packed, aligned(1))) T_UINT32_READ { uint32_t v; };
#pragma clang diagnostic pop
# 260 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __ROR(uint32_t op1, uint32_t op2)
{
  op2 %= 32U;
  if (op2 == 0U)
  {
    return op1;
  }
  return (op1 >> op2) | (op1 << (32U - op2));
}
# 295 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint8_t __CLZ(uint32_t value)
{
# 306 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
  if (value == 0U)
  {
    return 32U;
  }
  return __builtin_clz(value);
}
# 425 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __RRX(uint32_t value)
{
  uint32_t result;

  __asm volatile ("rrx %0, %1" : "=r" (result) : "r" (value) );
  return(result);
}
# 440 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint8_t __LDRBT(volatile uint8_t *ptr)
{
  uint32_t result;

  __asm volatile ("ldrbt %0, %1" : "=r" (result) : "Q" (*ptr) );
  return ((uint8_t) result);
}
# 455 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint16_t __LDRHT(volatile uint16_t *ptr)
{
  uint32_t result;

  __asm volatile ("ldrht %0, %1" : "=r" (result) : "Q" (*ptr) );
  return ((uint16_t) result);
}
# 470 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __LDRT(volatile uint32_t *ptr)
{
  uint32_t result;

  __asm volatile ("ldrt %0, %1" : "=r" (result) : "Q" (*ptr) );
  return(result);
}
# 485 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __STRBT(uint8_t value, volatile uint8_t *ptr)
{
  __asm volatile ("strbt %1, %0" : "=Q" (*ptr) : "r" ((uint32_t)value) );
}
# 497 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __STRHT(uint16_t value, volatile uint16_t *ptr)
{
  __asm volatile ("strht %1, %0" : "=Q" (*ptr) : "r" ((uint32_t)value) );
}
# 509 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __STRT(uint32_t value, volatile uint32_t *ptr)
{
  __asm volatile ("strt %1, %0" : "=Q" (*ptr) : "r" (value) );
}
# 737 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __enable_irq(void)
{
  __asm volatile ("cpsie i" : : : "memory");
}
# 750 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __disable_irq(void)
{
  __asm volatile ("cpsid i" : : : "memory");
}
# 762 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __get_CONTROL(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, control" : "=r" (result) );
  return(result);
}
# 792 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_CONTROL(uint32_t control)
{
  __asm volatile ("MSR control, %0" : : "r" (control) : "memory");
  __builtin_arm_isb(0xF);
}
# 818 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __get_IPSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, ipsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static __inline uint32_t __get_APSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, apsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static __inline uint32_t __get_xPSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, xpsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static __inline uint32_t __get_PSP(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, psp" : "=r" (result) );
  return(result);
}
# 890 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_PSP(uint32_t topOfProcStack)
{
  __asm volatile ("MSR psp, %0" : : "r" (topOfProcStack) : );
}
# 914 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __get_MSP(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, msp" : "=r" (result) );
  return(result);
}
# 944 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_MSP(uint32_t topOfMainStack)
{
  __asm volatile ("MSR msp, %0" : : "r" (topOfMainStack) : );
}
# 995 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline uint32_t __get_PRIMASK(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, primask" : "=r" (result) );
  return(result);
}
# 1025 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_PRIMASK(uint32_t priMask)
{
  __asm volatile ("MSR primask, %0" : : "r" (priMask) : "memory");
}
# 1053 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __enable_fault_irq(void)
{
  __asm volatile ("cpsie f" : : : "memory");
}







__attribute__((always_inline)) static __inline void __disable_fault_irq(void)
{
  __asm volatile ("cpsid f" : : : "memory");
}







__attribute__((always_inline)) static __inline uint32_t __get_BASEPRI(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, basepri" : "=r" (result) );
  return(result);
}
# 1105 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_BASEPRI(uint32_t basePri)
{
  __asm volatile ("MSR basepri, %0" : : "r" (basePri) : "memory");
}
# 1130 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_BASEPRI_MAX(uint32_t basePri)
{
  __asm volatile ("MSR basepri_max, %0" : : "r" (basePri) : "memory");
}







__attribute__((always_inline)) static __inline uint32_t __get_FAULTMASK(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, faultmask" : "=r" (result) );
  return(result);
}
# 1171 "./Source/bsp/cmsis_core\\cmsis_armclang.h" 3
__attribute__((always_inline)) static __inline void __set_FAULTMASK(uint32_t faultMask)
{
  __asm volatile ("MSR faultmask, %0" : : "r" (faultMask) : "memory");
}
# 48 "./Source/bsp/cmsis_core\\cmsis_compiler.h" 2 3
# 116 "./Source/bsp/cmsis_core\\core_cm3.h" 2 3
# 211 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef union
{
  struct
  {
    uint32_t _reserved0:27;
    uint32_t Q:1;
    uint32_t V:1;
    uint32_t C:1;
    uint32_t Z:1;
    uint32_t N:1;
  } b;
  uint32_t w;
} APSR_Type;
# 245 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef union
{
  struct
  {
    uint32_t ISR:9;
    uint32_t _reserved0:23;
  } b;
  uint32_t w;
} IPSR_Type;
# 263 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef union
{
  struct
  {
    uint32_t ISR:9;
    uint32_t _reserved0:1;
    uint32_t ICI_IT_1:6;
    uint32_t _reserved1:8;
    uint32_t T:1;
    uint32_t ICI_IT_2:2;
    uint32_t Q:1;
    uint32_t V:1;
    uint32_t C:1;
    uint32_t Z:1;
    uint32_t N:1;
  } b;
  uint32_t w;
} xPSR_Type;
# 314 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef union
{
  struct
  {
    uint32_t nPRIV:1;
    uint32_t SPSEL:1;
    uint32_t _reserved1:30;
  } b;
  uint32_t w;
} CONTROL_Type;
# 345 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile uint32_t ISER[8U];
        uint32_t RESERVED0[24U];
  volatile uint32_t ICER[8U];
        uint32_t RESERVED1[24U];
  volatile uint32_t ISPR[8U];
        uint32_t RESERVED2[24U];
  volatile uint32_t ICPR[8U];
        uint32_t RESERVED3[24U];
  volatile uint32_t IABR[8U];
        uint32_t RESERVED4[56U];
  volatile uint8_t IP[240U];
        uint32_t RESERVED5[644U];
  volatile uint32_t STIR;
} NVIC_Type;
# 379 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile const uint32_t CPUID;
  volatile uint32_t ICSR;
  volatile uint32_t VTOR;
  volatile uint32_t AIRCR;
  volatile uint32_t SCR;
  volatile uint32_t CCR;
  volatile uint8_t SHP[12U];
  volatile uint32_t SHCSR;
  volatile uint32_t CFSR;
  volatile uint32_t HFSR;
  volatile uint32_t DFSR;
  volatile uint32_t MMFAR;
  volatile uint32_t BFAR;
  volatile uint32_t AFSR;
  volatile const uint32_t PFR[2U];
  volatile const uint32_t DFR;
  volatile const uint32_t ADR;
  volatile const uint32_t MMFR[4U];
  volatile const uint32_t ISAR[5U];
        uint32_t RESERVED0[5U];
  volatile uint32_t CPACR;
} SCB_Type;
# 660 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
        uint32_t RESERVED0[1U];
  volatile const uint32_t ICTR;



        uint32_t RESERVED1[1U];

} SCnSCB_Type;
# 706 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile uint32_t CTRL;
  volatile uint32_t LOAD;
  volatile uint32_t VAL;
  volatile const uint32_t CALIB;
} SysTick_Type;
# 758 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile union
  {
    volatile uint8_t u8;
    volatile uint16_t u16;
    volatile uint32_t u32;
  } PORT [32U];
        uint32_t RESERVED0[864U];
  volatile uint32_t TER;
        uint32_t RESERVED1[15U];
  volatile uint32_t TPR;
        uint32_t RESERVED2[15U];
  volatile uint32_t TCR;
        uint32_t RESERVED3[32U];
        uint32_t RESERVED4[43U];
  volatile uint32_t LAR;
  volatile const uint32_t LSR;
        uint32_t RESERVED5[6U];
  volatile const uint32_t PID4;
  volatile const uint32_t PID5;
  volatile const uint32_t PID6;
  volatile const uint32_t PID7;
  volatile const uint32_t PID0;
  volatile const uint32_t PID1;
  volatile const uint32_t PID2;
  volatile const uint32_t PID3;
  volatile const uint32_t CID0;
  volatile const uint32_t CID1;
  volatile const uint32_t CID2;
  volatile const uint32_t CID3;
} ITM_Type;
# 846 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile uint32_t CTRL;
  volatile uint32_t CYCCNT;
  volatile uint32_t CPICNT;
  volatile uint32_t EXCCNT;
  volatile uint32_t SLEEPCNT;
  volatile uint32_t LSUCNT;
  volatile uint32_t FOLDCNT;
  volatile const uint32_t PCSR;
  volatile uint32_t COMP0;
  volatile uint32_t MASK0;
  volatile uint32_t FUNCTION0;
        uint32_t RESERVED0[1U];
  volatile uint32_t COMP1;
  volatile uint32_t MASK1;
  volatile uint32_t FUNCTION1;
        uint32_t RESERVED1[1U];
  volatile uint32_t COMP2;
  volatile uint32_t MASK2;
  volatile uint32_t FUNCTION2;
        uint32_t RESERVED2[1U];
  volatile uint32_t COMP3;
  volatile uint32_t MASK3;
  volatile uint32_t FUNCTION3;
} DWT_Type;
# 993 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile const uint32_t SSPSR;
  volatile uint32_t CSPSR;
        uint32_t RESERVED0[2U];
  volatile uint32_t ACPR;
        uint32_t RESERVED1[55U];
  volatile uint32_t SPPR;
        uint32_t RESERVED2[131U];
  volatile const uint32_t FFSR;
  volatile uint32_t FFCR;
  volatile const uint32_t FSCR;
        uint32_t RESERVED3[759U];
  volatile const uint32_t TRIGGER;
  volatile const uint32_t FIFO0;
  volatile const uint32_t ITATBCTR2;
        uint32_t RESERVED4[1U];
  volatile const uint32_t ITATBCTR0;
  volatile const uint32_t FIFO1;
  volatile uint32_t ITCTRL;
        uint32_t RESERVED5[39U];
  volatile uint32_t CLAIMSET;
  volatile uint32_t CLAIMCLR;
        uint32_t RESERVED7[8U];
  volatile const uint32_t DEVID;
  volatile const uint32_t DEVTYPE;
} TPI_Type;
# 1155 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile const uint32_t TYPE;
  volatile uint32_t CTRL;
  volatile uint32_t RNR;
  volatile uint32_t RBAR;
  volatile uint32_t RASR;
  volatile uint32_t RBAR_A1;
  volatile uint32_t RASR_A1;
  volatile uint32_t RBAR_A2;
  volatile uint32_t RASR_A2;
  volatile uint32_t RBAR_A3;
  volatile uint32_t RASR_A3;
} MPU_Type;
# 1251 "./Source/bsp/cmsis_core\\core_cm3.h" 3
typedef struct
{
  volatile uint32_t DHCSR;
  volatile uint32_t DCRSR;
  volatile uint32_t DCRDR;
  volatile uint32_t DEMCR;
} CoreDebug_Type;
# 1477 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_SetPriorityGrouping(uint32_t PriorityGroup)
{
  uint32_t reg_value;
  uint32_t PriorityGroupTmp = (PriorityGroup & (uint32_t)0x07UL);

  reg_value = ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR;
  reg_value &= ~((uint32_t)((0xFFFFUL << 16U) | (7UL << 8U)));
  reg_value = (reg_value |
                ((uint32_t)0x5FAUL << 16U) |
                (PriorityGroupTmp << 8U) );
  ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR = reg_value;
}







static __inline uint32_t __NVIC_GetPriorityGrouping(void)
{
  return ((uint32_t)((((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR & (7UL << 8U)) >> 8U));
}
# 1508 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_EnableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    __asm volatile("":::"memory");
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
    __asm volatile("":::"memory");
  }
}
# 1527 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t __NVIC_GetEnableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1546 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_DisableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
    __builtin_arm_dsb(0xF);
    __builtin_arm_isb(0xF);
  }
}
# 1565 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t __NVIC_GetPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISPR[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1584 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_SetPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISPR[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
  }
}
# 1599 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_ClearPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ICPR[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
  }
}
# 1616 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t __NVIC_GetActive(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IABR[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1638 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_SetPriority(IRQn_Type IRQn, uint32_t priority)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IP[((uint32_t)IRQn)] = (uint8_t)((priority << (8U - 5)) & (uint32_t)0xFFUL);
  }
  else
  {
    ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHP[(((uint32_t)IRQn) & 0xFUL)-4UL] = (uint8_t)((priority << (8U - 5)) & (uint32_t)0xFFUL);
  }
}
# 1660 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t __NVIC_GetPriority(IRQn_Type IRQn)
{

  if ((int32_t)(IRQn) >= 0)
  {
    return(((uint32_t)((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IP[((uint32_t)IRQn)] >> (8U - 5)));
  }
  else
  {
    return(((uint32_t)((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHP[(((uint32_t)IRQn) & 0xFUL)-4UL] >> (8U - 5)));
  }
}
# 1685 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t NVIC_EncodePriority (uint32_t PriorityGroup, uint32_t PreemptPriority, uint32_t SubPriority)
{
  uint32_t PriorityGroupTmp = (PriorityGroup & (uint32_t)0x07UL);
  uint32_t PreemptPriorityBits;
  uint32_t SubPriorityBits;

  PreemptPriorityBits = ((7UL - PriorityGroupTmp) > (uint32_t)(5)) ? (uint32_t)(5) : (uint32_t)(7UL - PriorityGroupTmp);
  SubPriorityBits = ((PriorityGroupTmp + (uint32_t)(5)) < (uint32_t)7UL) ? (uint32_t)0UL : (uint32_t)((PriorityGroupTmp - 7UL) + (uint32_t)(5));

  return (
           ((PreemptPriority & (uint32_t)((1UL << (PreemptPriorityBits)) - 1UL)) << SubPriorityBits) |
           ((SubPriority & (uint32_t)((1UL << (SubPriorityBits )) - 1UL)))
         );
}
# 1712 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void NVIC_DecodePriority (uint32_t Priority, uint32_t PriorityGroup, uint32_t* const pPreemptPriority, uint32_t* const pSubPriority)
{
  uint32_t PriorityGroupTmp = (PriorityGroup & (uint32_t)0x07UL);
  uint32_t PreemptPriorityBits;
  uint32_t SubPriorityBits;

  PreemptPriorityBits = ((7UL - PriorityGroupTmp) > (uint32_t)(5)) ? (uint32_t)(5) : (uint32_t)(7UL - PriorityGroupTmp);
  SubPriorityBits = ((PriorityGroupTmp + (uint32_t)(5)) < (uint32_t)7UL) ? (uint32_t)0UL : (uint32_t)((PriorityGroupTmp - 7UL) + (uint32_t)(5));

  *pPreemptPriority = (Priority >> SubPriorityBits) & (uint32_t)((1UL << (PreemptPriorityBits)) - 1UL);
  *pSubPriority = (Priority ) & (uint32_t)((1UL << (SubPriorityBits )) - 1UL);
}
# 1735 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline void __NVIC_SetVector(IRQn_Type IRQn, uint32_t vector)
{
  uint32_t *vectors = (uint32_t *)((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->VTOR;
  vectors[(int32_t)IRQn + 16] = vector;

}
# 1751 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t __NVIC_GetVector(IRQn_Type IRQn)
{
  uint32_t *vectors = (uint32_t *)((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->VTOR;
  return vectors[(int32_t)IRQn + 16];
}






__attribute__((__noreturn__)) static __inline void __NVIC_SystemReset(void)
{
  __builtin_arm_dsb(0xF);

  ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR = (uint32_t)((0x5FAUL << 16U) |
                           (((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR & (7UL << 8U)) |
                            (1UL << 2U) );
  __builtin_arm_dsb(0xF);

  for(;;)
  {
    __builtin_arm_nop();
  }
}
# 1784 "./Source/bsp/cmsis_core\\core_cm3.h" 3
# 1 "./Source/bsp/cmsis_core\\mpu_armv7.h" 1 3
# 29 "./Source/bsp/cmsis_core\\mpu_armv7.h" 3
# 183 "./Source/bsp/cmsis_core\\mpu_armv7.h" 3
typedef struct {
  uint32_t RBAR; //!< The region base address register value (RBAR)
  uint32_t RASR; //!< The region attribute and size register value (RASR) \ref MPU_RASR
} ARM_MPU_Region_t;




static __inline void ARM_MPU_Enable(uint32_t MPU_Control)
{
  __builtin_arm_dmb(0xF);
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->CTRL = MPU_Control | (1UL );

  ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHCSR |= (1UL << 16U);

  __builtin_arm_dsb(0xF);
  __builtin_arm_isb(0xF);
}



static __inline void ARM_MPU_Disable(void)
{
  __builtin_arm_dmb(0xF);

  ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHCSR &= ~(1UL << 16U);

  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->CTRL &= ~(1UL );
  __builtin_arm_dsb(0xF);
  __builtin_arm_isb(0xF);
}




static __inline void ARM_MPU_ClrRegion(uint32_t rnr)
{
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RNR = rnr;
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RASR = 0U;
}





static __inline void ARM_MPU_SetRegion(uint32_t rbar, uint32_t rasr)
{
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RBAR = rbar;
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RASR = rasr;
}






static __inline void ARM_MPU_SetRegionEx(uint32_t rnr, uint32_t rbar, uint32_t rasr)
{
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RNR = rnr;
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RBAR = rbar;
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RASR = rasr;
}






static __inline void ARM_MPU_OrderedMemcpy(volatile uint32_t* dst, const uint32_t* __restrict src, uint32_t len)
{
  uint32_t i;
  for (i = 0U; i < len; ++i)
  {
    dst[i] = src[i];
  }
}





static __inline void ARM_MPU_Load(ARM_MPU_Region_t const* table, uint32_t cnt)
{
  const uint32_t rowWordSize = sizeof(ARM_MPU_Region_t)/4U;
  while (cnt > 4U) {
    ARM_MPU_OrderedMemcpy(&(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RBAR), &(table->RBAR), 4U*rowWordSize);
    table += 4U;
    cnt -= 4U;
  }
  ARM_MPU_OrderedMemcpy(&(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->RBAR), &(table->RBAR), cnt*rowWordSize);
}
# 1785 "./Source/bsp/cmsis_core\\core_cm3.h" 2 3
# 1805 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t SCB_GetFPUType(void)
{
    return 0U;
}
# 1836 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t SysTick_Config(uint32_t ticks)
{
  if ((ticks - 1UL) > (0xFFFFFFUL ))
  {
    return (1UL);
  }

  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->LOAD = (uint32_t)(ticks - 1UL);
  __NVIC_SetPriority (SysTick_IRQn, (1UL << 5) - 1UL);
  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->VAL = 0UL;
  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->CTRL = (1UL << 2U) |
                   (1UL << 1U) |
                   (1UL );
  return (0UL);
}
# 1866 "./Source/bsp/cmsis_core\\core_cm3.h" 3
extern volatile int32_t ITM_RxBuffer;
# 1878 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline uint32_t ITM_SendChar (uint32_t ch)
{
  if (((((ITM_Type *) (0xE0000000UL) )->TCR & (1UL )) != 0UL) &&
      ((((ITM_Type *) (0xE0000000UL) )->TER & 1UL ) != 0UL) )
  {
    while (((ITM_Type *) (0xE0000000UL) )->PORT[0U].u32 == 0UL)
    {
      __builtin_arm_nop();
    }
    ((ITM_Type *) (0xE0000000UL) )->PORT[0U].u8 = (uint8_t)ch;
  }
  return (ch);
}
# 1899 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline int32_t ITM_ReceiveChar (void)
{
  int32_t ch = -1;

  if (ITM_RxBuffer != ((int32_t)0x5AA55AA5U))
  {
    ch = ITM_RxBuffer;
    ITM_RxBuffer = ((int32_t)0x5AA55AA5U);
  }

  return (ch);
}
# 1919 "./Source/bsp/cmsis_core\\core_cm3.h" 3
static __inline int32_t ITM_CheckChar (void)
{

  if (ITM_RxBuffer == ((int32_t)0x5AA55AA5U))
  {
    return (0);
  }
  else
  {
    return (1);
  }
}
# 107 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h" 2
# 1 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\system_LPC17xx.h" 1
# 49 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\system_LPC17xx.h"
extern uint32_t SystemCoreClock;






extern void SystemInit (void);







extern void SystemCoreClockUpdate (void);
# 108 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h" 2
# 120 "C:/Users/f515-ej011t/AppData/Local/Arm/Packs/Keil/LPC1700_DFP/2.7.2/Device/Include\\LPC17xx.h"
typedef struct
{
  volatile uint32_t FLASHCFG;
       uint32_t RESERVED0[31];
  volatile uint32_t PLL0CON;
  volatile uint32_t PLL0CFG;
  volatile const uint32_t PLL0STAT;
  volatile uint32_t PLL0FEED;
       uint32_t RESERVED1[4];
  volatile uint32_t PLL1CON;
  volatile uint32_t PLL1CFG;
  volatile const uint32_t PLL1STAT;
  volatile uint32_t PLL1FEED;
       uint32_t RESERVED2[4];
  volatile uint32_t PCON;
  volatile uint32_t PCONP;
       uint32_t RESERVED3[15];
  volatile uint32_t CCLKCFG;
  volatile uint32_t USBCLKCFG;
  volatile uint32_t CLKSRCSEL;
  volatile uint32_t CANSLEEPCLR;
  volatile uint32_t CANWAKEFLAGS;
       uint32_t RESERVED4[10];
  volatile uint32_t EXTINT;
       uint32_t RESERVED5;
  volatile uint32_t EXTMODE;
  volatile uint32_t EXTPOLAR;
       uint32_t RESERVED6[12];
  volatile uint32_t RSID;
       uint32_t RESERVED7[7];
  volatile uint32_t SCS;
  volatile uint32_t IRCTRIM;
  volatile uint32_t PCLKSEL0;
  volatile uint32_t PCLKSEL1;
       uint32_t RESERVED8[4];
  volatile uint32_t USBIntSt;
  volatile uint32_t DMAREQSEL;
  volatile uint32_t CLKOUTCFG;
 } LPC_SC_TypeDef;



typedef struct
{
  volatile uint32_t PINSEL0;
  volatile uint32_t PINSEL1;
  volatile uint32_t PINSEL2;
  volatile uint32_t PINSEL3;
  volatile uint32_t PINSEL4;
  volatile uint32_t PINSEL5;
  volatile uint32_t PINSEL6;
  volatile uint32_t PINSEL7;
  volatile uint32_t PINSEL8;
  volatile uint32_t PINSEL9;
  volatile uint32_t PINSEL10;
       uint32_t RESERVED0[5];
  volatile uint32_t PINMODE0;
  volatile uint32_t PINMODE1;
  volatile uint32_t PINMODE2;
  volatile uint32_t PINMODE3;
  volatile uint32_t PINMODE4;
  volatile uint32_t PINMODE5;
  volatile uint32_t PINMODE6;
  volatile uint32_t PINMODE7;
  volatile uint32_t PINMODE8;
  volatile uint32_t PINMODE9;
  volatile uint32_t PINMODE_OD0;
  volatile uint32_t PINMODE_OD1;
  volatile uint32_t PINMODE_OD2;
  volatile uint32_t PINMODE_OD3;
  volatile uint32_t PINMODE_OD4;
  volatile uint32_t I2CPADCFG;
} LPC_PINCON_TypeDef;



typedef struct
{
  union {
    volatile uint32_t FIODIR;
    struct {
      volatile uint16_t FIODIRL;
      volatile uint16_t FIODIRH;
    };
    struct {
      volatile uint8_t FIODIR0;
      volatile uint8_t FIODIR1;
      volatile uint8_t FIODIR2;
      volatile uint8_t FIODIR3;
    };
  };
  uint32_t RESERVED0[3];
  union {
    volatile uint32_t FIOMASK;
    struct {
      volatile uint16_t FIOMASKL;
      volatile uint16_t FIOMASKH;
    };
    struct {
      volatile uint8_t FIOMASK0;
      volatile uint8_t FIOMASK1;
      volatile uint8_t FIOMASK2;
      volatile uint8_t FIOMASK3;
    };
  };
  union {
    volatile uint32_t FIOPIN;
    struct {
      volatile uint16_t FIOPINL;
      volatile uint16_t FIOPINH;
    };
    struct {
      volatile uint8_t FIOPIN0;
      volatile uint8_t FIOPIN1;
      volatile uint8_t FIOPIN2;
      volatile uint8_t FIOPIN3;
    };
  };
  union {
    volatile uint32_t FIOSET;
    struct {
      volatile uint16_t FIOSETL;
      volatile uint16_t FIOSETH;
    };
    struct {
      volatile uint8_t FIOSET0;
      volatile uint8_t FIOSET1;
      volatile uint8_t FIOSET2;
      volatile uint8_t FIOSET3;
    };
  };
  union {
    volatile uint32_t FIOCLR;
    struct {
      volatile uint16_t FIOCLRL;
      volatile uint16_t FIOCLRH;
    };
    struct {
      volatile uint8_t FIOCLR0;
      volatile uint8_t FIOCLR1;
      volatile uint8_t FIOCLR2;
      volatile uint8_t FIOCLR3;
    };
  };
} LPC_GPIO_TypeDef;


typedef struct
{
  volatile const uint32_t IntStatus;
  volatile const uint32_t IO0IntStatR;
  volatile const uint32_t IO0IntStatF;
  volatile uint32_t IO0IntClr;
  volatile uint32_t IO0IntEnR;
  volatile uint32_t IO0IntEnF;
       uint32_t RESERVED0[3];
  volatile const uint32_t IO2IntStatR;
  volatile const uint32_t IO2IntStatF;
  volatile uint32_t IO2IntClr;
  volatile uint32_t IO2IntEnR;
  volatile uint32_t IO2IntEnF;
} LPC_GPIOINT_TypeDef;



typedef struct
{
  volatile uint32_t IR;
  volatile uint32_t TCR;
  volatile uint32_t TC;
  volatile uint32_t PR;
  volatile uint32_t PC;
  volatile uint32_t MCR;
  volatile uint32_t MR0;
  volatile uint32_t MR1;
  volatile uint32_t MR2;
  volatile uint32_t MR3;
  volatile uint32_t CCR;
  volatile const uint32_t CR0;
  volatile const uint32_t CR1;
       uint32_t RESERVED0[2];
  volatile uint32_t EMR;
       uint32_t RESERVED1[12];
  volatile uint32_t CTCR;
} LPC_TIM_TypeDef;



typedef struct
{
  volatile uint32_t IR;
  volatile uint32_t TCR;
  volatile uint32_t TC;
  volatile uint32_t PR;
  volatile uint32_t PC;
  volatile uint32_t MCR;
  volatile uint32_t MR0;
  volatile uint32_t MR1;
  volatile uint32_t MR2;
  volatile uint32_t MR3;
  volatile uint32_t CCR;
  volatile const uint32_t CR0;
  volatile const uint32_t CR1;
  volatile const uint32_t CR2;
  volatile const uint32_t CR3;
       uint32_t RESERVED0;
  volatile uint32_t MR4;
  volatile uint32_t MR5;
  volatile uint32_t MR6;
  volatile uint32_t PCR;
  volatile uint32_t LER;
       uint32_t RESERVED1[7];
  volatile uint32_t CTCR;
} LPC_PWM_TypeDef;



typedef struct
{
  union {
  volatile const uint8_t RBR;
  volatile uint8_t THR;
  volatile uint8_t DLL;
       uint32_t RESERVED0;
  };
  union {
  volatile uint8_t DLM;
  volatile uint32_t IER;
  };
  union {
  volatile const uint32_t IIR;
  volatile uint8_t FCR;
  };
  volatile uint8_t LCR;
       uint8_t RESERVED1[7];
  volatile const uint8_t LSR;
       uint8_t RESERVED2[7];
  volatile uint8_t SCR;
       uint8_t RESERVED3[3];
  volatile uint32_t ACR;
  volatile uint8_t ICR;
       uint8_t RESERVED4[3];
  volatile uint8_t FDR;
       uint8_t RESERVED5[7];
  volatile uint8_t TER;
       uint8_t RESERVED6[3];
} LPC_UART_TypeDef;


typedef struct
{
  union {
  volatile const uint8_t RBR;
  volatile uint8_t THR;
  volatile uint8_t DLL;
       uint32_t RESERVED0;
  };
  union {
  volatile uint8_t DLM;
       uint8_t RESERVED1[3];
  volatile uint32_t IER;
  };
  union {
  volatile const uint32_t IIR;
  volatile uint8_t FCR;
  };
  volatile uint8_t LCR;
       uint8_t RESERVED2[3];
  volatile uint8_t MCR;
       uint8_t RESERVED3[3];
  volatile const uint8_t LSR;
       uint8_t RESERVED4[3];
  volatile const uint8_t MSR;
       uint8_t RESERVED5[3];
  volatile uint8_t SCR;
       uint8_t RESERVED6[3];
  volatile uint32_t ACR;
       uint32_t RESERVED7;
  volatile uint32_t FDR;
       uint32_t RESERVED8;
  volatile uint8_t TER;
       uint8_t RESERVED9[27];
  volatile uint8_t RS485CTRL;
       uint8_t RESERVED10[3];
  volatile uint8_t ADRMATCH;
       uint8_t RESERVED11[3];
  volatile uint8_t RS485DLY;
       uint8_t RESERVED12[3];
} LPC_UART1_TypeDef;



typedef struct
{
  volatile uint32_t SPCR;
  volatile const uint32_t SPSR;
  volatile uint32_t SPDR;
  volatile uint32_t SPCCR;
       uint32_t RESERVED0[3];
  volatile uint32_t SPINT;
} LPC_SPI_TypeDef;



typedef struct
{
  volatile uint32_t CR0;
  volatile uint32_t CR1;
  volatile uint32_t DR;
  volatile const uint32_t SR;
  volatile uint32_t CPSR;
  volatile uint32_t IMSC;
  volatile uint32_t RIS;
  volatile uint32_t MIS;
  volatile uint32_t ICR;
  volatile uint32_t DMACR;
} LPC_SSP_TypeDef;



typedef struct
{
  volatile uint32_t I2CONSET;
  volatile const uint32_t I2STAT;
  volatile uint32_t I2DAT;
  volatile uint32_t I2ADR0;
  volatile uint32_t I2SCLH;
  volatile uint32_t I2SCLL;
  volatile uint32_t I2CONCLR;
  volatile uint32_t MMCTRL;
  volatile uint32_t I2ADR1;
  volatile uint32_t I2ADR2;
  volatile uint32_t I2ADR3;
  volatile const uint32_t I2DATA_BUFFER;
  volatile uint32_t I2MASK0;
  volatile uint32_t I2MASK1;
  volatile uint32_t I2MASK2;
  volatile uint32_t I2MASK3;
} LPC_I2C_TypeDef;



typedef struct
{
  volatile uint32_t I2SDAO;
  volatile uint32_t I2SDAI;
  volatile uint32_t I2STXFIFO;
  volatile const uint32_t I2SRXFIFO;
  volatile const uint32_t I2SSTATE;
  volatile uint32_t I2SDMA1;
  volatile uint32_t I2SDMA2;
  volatile uint32_t I2SIRQ;
  volatile uint32_t I2STXRATE;
  volatile uint32_t I2SRXRATE;
  volatile uint32_t I2STXBITRATE;
  volatile uint32_t I2SRXBITRATE;
  volatile uint32_t I2STXMODE;
  volatile uint32_t I2SRXMODE;
} LPC_I2S_TypeDef;



typedef struct
{
  volatile uint32_t RICOMPVAL;
  volatile uint32_t RIMASK;
  volatile uint8_t RICTRL;
       uint8_t RESERVED0[3];
  volatile uint32_t RICOUNTER;
} LPC_RIT_TypeDef;



typedef struct
{
  volatile uint8_t ILR;
       uint8_t RESERVED0[7];
  volatile uint8_t CCR;
       uint8_t RESERVED1[3];
  volatile uint8_t CIIR;
       uint8_t RESERVED2[3];
  volatile uint8_t AMR;
       uint8_t RESERVED3[3];
  volatile const uint32_t CTIME0;
  volatile const uint32_t CTIME1;
  volatile const uint32_t CTIME2;
  volatile uint8_t SEC;
       uint8_t RESERVED4[3];
  volatile uint8_t MIN;
       uint8_t RESERVED5[3];
  volatile uint8_t HOUR;
       uint8_t RESERVED6[3];
  volatile uint8_t DOM;
       uint8_t RESERVED7[3];
  volatile uint8_t DOW;
       uint8_t RESERVED8[3];
  volatile uint16_t DOY;
       uint16_t RESERVED9;
  volatile uint8_t MONTH;
       uint8_t RESERVED10[3];
  volatile uint16_t YEAR;
       uint16_t RESERVED11;
  volatile uint32_t CALIBRATION;
  volatile uint32_t GPREG0;
  volatile uint32_t GPREG1;
  volatile uint32_t GPREG2;
  volatile uint32_t GPREG3;
  volatile uint32_t GPREG4;
  volatile uint8_t RTC_AUXEN;
       uint8_t RESERVED12[3];
  volatile uint8_t RTC_AUX;
       uint8_t RESERVED13[3];
  volatile uint8_t ALSEC;
       uint8_t RESERVED14[3];
  volatile uint8_t ALMIN;
       uint8_t RESERVED15[3];
  volatile uint8_t ALHOUR;
       uint8_t RESERVED16[3];
  volatile uint8_t ALDOM;
       uint8_t RESERVED17[3];
  volatile uint8_t ALDOW;
       uint8_t RESERVED18[3];
  volatile uint16_t ALDOY;
       uint16_t RESERVED19;
  volatile uint8_t ALMON;
       uint8_t RESERVED20[3];
  volatile uint16_t ALYEAR;
       uint16_t RESERVED21;
} LPC_RTC_TypeDef;



typedef struct
{
  volatile uint8_t WDMOD;
       uint8_t RESERVED0[3];
  volatile uint32_t WDTC;
  volatile uint8_t WDFEED;
       uint8_t RESERVED1[3];
  volatile const uint32_t WDTV;
  volatile uint32_t WDCLKSEL;
} LPC_WDT_TypeDef;



typedef struct
{
  volatile uint32_t ADCR;
  volatile uint32_t ADGDR;
       uint32_t RESERVED0;
  volatile uint32_t ADINTEN;
  volatile const uint32_t ADDR0;
  volatile const uint32_t ADDR1;
  volatile const uint32_t ADDR2;
  volatile const uint32_t ADDR3;
  volatile const uint32_t ADDR4;
  volatile const uint32_t ADDR5;
  volatile const uint32_t ADDR6;
  volatile const uint32_t ADDR7;
  volatile const uint32_t ADSTAT;
  volatile uint32_t ADTRM;
} LPC_ADC_TypeDef;



typedef struct
{
  volatile uint32_t DACR;
  volatile uint32_t DACCTRL;
  volatile uint16_t DACCNTVAL;
       uint16_t RESERVED;
} LPC_DAC_TypeDef;



typedef struct
{
  volatile const uint32_t MCCON;
  volatile uint32_t MCCON_SET;
  volatile uint32_t MCCON_CLR;
  volatile const uint32_t MCCAPCON;
  volatile uint32_t MCCAPCON_SET;
  volatile uint32_t MCCAPCON_CLR;
  volatile uint32_t MCTIM0;
  volatile uint32_t MCTIM1;
  volatile uint32_t MCTIM2;
  volatile uint32_t MCPER0;
  volatile uint32_t MCPER1;
  volatile uint32_t MCPER2;
  volatile uint32_t MCPW0;
  volatile uint32_t MCPW1;
  volatile uint32_t MCPW2;
  volatile uint32_t MCDEADTIME;
  volatile uint32_t MCCCP;
  volatile uint32_t MCCR0;
  volatile uint32_t MCCR1;
  volatile uint32_t MCCR2;
  volatile const uint32_t MCINTEN;
  volatile uint32_t MCINTEN_SET;
  volatile uint32_t MCINTEN_CLR;
  volatile const uint32_t MCCNTCON;
  volatile uint32_t MCCNTCON_SET;
  volatile uint32_t MCCNTCON_CLR;
  volatile const uint32_t MCINTFLAG;
  volatile uint32_t MCINTFLAG_SET;
  volatile uint32_t MCINTFLAG_CLR;
  volatile uint32_t MCCAP_CLR;
} LPC_MCPWM_TypeDef;



typedef struct
{
  volatile uint32_t QEICON;
  volatile const uint32_t QEISTAT;
  volatile uint32_t QEICONF;
  volatile const uint32_t QEIPOS;
  volatile uint32_t QEIMAXPOS;
  volatile uint32_t CMPOS0;
  volatile uint32_t CMPOS1;
  volatile uint32_t CMPOS2;
  volatile const uint32_t INXCNT;
  volatile uint32_t INXCMP;
  volatile uint32_t QEILOAD;
  volatile const uint32_t QEITIME;
  volatile const uint32_t QEIVEL;
  volatile const uint32_t QEICAP;
  volatile uint32_t VELCOMP;
  volatile uint32_t FILTER;
       uint32_t RESERVED0[998];
  volatile uint32_t QEIIEC;
  volatile uint32_t QEIIES;
  volatile const uint32_t QEIINTSTAT;
  volatile const uint32_t QEIIE;
  volatile uint32_t QEICLR;
  volatile uint32_t QEISET;
} LPC_QEI_TypeDef;



typedef struct
{
  volatile uint32_t mask[512];
} LPC_CANAF_RAM_TypeDef;


typedef struct
{
  volatile uint32_t AFMR;
  volatile uint32_t SFF_sa;
  volatile uint32_t SFF_GRP_sa;
  volatile uint32_t EFF_sa;
  volatile uint32_t EFF_GRP_sa;
  volatile uint32_t ENDofTable;
  volatile const uint32_t LUTerrAd;
  volatile const uint32_t LUTerr;
  volatile uint32_t FCANIE;
  volatile uint32_t FCANIC0;
  volatile uint32_t FCANIC1;
} LPC_CANAF_TypeDef;


typedef struct
{
  volatile const uint32_t CANTxSR;
  volatile const uint32_t CANRxSR;
  volatile const uint32_t CANMSR;
} LPC_CANCR_TypeDef;


typedef struct
{
  volatile uint32_t MOD;
  volatile uint32_t CMR;
  volatile uint32_t GSR;
  volatile const uint32_t ICR;
  volatile uint32_t IER;
  volatile uint32_t BTR;
  volatile uint32_t EWL;
  volatile const uint32_t SR;
  volatile uint32_t RFS;
  volatile uint32_t RID;
  volatile uint32_t RDA;
  volatile uint32_t RDB;
  volatile uint32_t TFI1;
  volatile uint32_t TID1;
  volatile uint32_t TDA1;
  volatile uint32_t TDB1;
  volatile uint32_t TFI2;
  volatile uint32_t TID2;
  volatile uint32_t TDA2;
  volatile uint32_t TDB2;
  volatile uint32_t TFI3;
  volatile uint32_t TID3;
  volatile uint32_t TDA3;
  volatile uint32_t TDB3;
} LPC_CAN_TypeDef;



typedef struct
{
  volatile const uint32_t DMACIntStat;
  volatile const uint32_t DMACIntTCStat;
  volatile uint32_t DMACIntTCClear;
  volatile const uint32_t DMACIntErrStat;
  volatile uint32_t DMACIntErrClr;
  volatile const uint32_t DMACRawIntTCStat;
  volatile const uint32_t DMACRawIntErrStat;
  volatile const uint32_t DMACEnbldChns;
  volatile uint32_t DMACSoftBReq;
  volatile uint32_t DMACSoftSReq;
  volatile uint32_t DMACSoftLBReq;
  volatile uint32_t DMACSoftLSReq;
  volatile uint32_t DMACConfig;
  volatile uint32_t DMACSync;
} LPC_GPDMA_TypeDef;


typedef struct
{
  volatile uint32_t DMACCSrcAddr;
  volatile uint32_t DMACCDestAddr;
  volatile uint32_t DMACCLLI;
  volatile uint32_t DMACCControl;
  volatile uint32_t DMACCConfig;
} LPC_GPDMACH_TypeDef;



typedef struct
{
  volatile const uint32_t HcRevision;
  volatile uint32_t HcControl;
  volatile uint32_t HcCommandStatus;
  volatile uint32_t HcInterruptStatus;
  volatile uint32_t HcInterruptEnable;
  volatile uint32_t HcInterruptDisable;
  volatile uint32_t HcHCCA;
  volatile const uint32_t HcPeriodCurrentED;
  volatile uint32_t HcControlHeadED;
  volatile uint32_t HcControlCurrentED;
  volatile uint32_t HcBulkHeadED;
  volatile uint32_t HcBulkCurrentED;
  volatile const uint32_t HcDoneHead;
  volatile uint32_t HcFmInterval;
  volatile const uint32_t HcFmRemaining;
  volatile const uint32_t HcFmNumber;
  volatile uint32_t HcPeriodicStart;
  volatile uint32_t HcLSTreshold;
  volatile uint32_t HcRhDescriptorA;
  volatile uint32_t HcRhDescriptorB;
  volatile uint32_t HcRhStatus;
  volatile uint32_t HcRhPortStatus1;
  volatile uint32_t HcRhPortStatus2;
       uint32_t RESERVED0[40];
  volatile const uint32_t Module_ID;

  volatile const uint32_t OTGIntSt;
  volatile uint32_t OTGIntEn;
  volatile uint32_t OTGIntSet;
  volatile uint32_t OTGIntClr;
  volatile uint32_t OTGStCtrl;
  volatile uint32_t OTGTmr;
       uint32_t RESERVED1[58];

  volatile const uint32_t USBDevIntSt;
  volatile uint32_t USBDevIntEn;
  volatile uint32_t USBDevIntClr;
  volatile uint32_t USBDevIntSet;

  volatile uint32_t USBCmdCode;
  volatile const uint32_t USBCmdData;

  volatile const uint32_t USBRxData;
  volatile uint32_t USBTxData;
  volatile const uint32_t USBRxPLen;
  volatile uint32_t USBTxPLen;
  volatile uint32_t USBCtrl;
  volatile uint32_t USBDevIntPri;

  volatile const uint32_t USBEpIntSt;
  volatile uint32_t USBEpIntEn;
  volatile uint32_t USBEpIntClr;
  volatile uint32_t USBEpIntSet;
  volatile uint32_t USBEpIntPri;

  volatile uint32_t USBReEp;
  volatile uint32_t USBEpInd;
  volatile uint32_t USBMaxPSize;

  volatile const uint32_t USBDMARSt;
  volatile uint32_t USBDMARClr;
  volatile uint32_t USBDMARSet;
       uint32_t RESERVED2[9];
  volatile uint32_t USBUDCAH;
  volatile const uint32_t USBEpDMASt;
  volatile uint32_t USBEpDMAEn;
  volatile uint32_t USBEpDMADis;
  volatile const uint32_t USBDMAIntSt;
  volatile uint32_t USBDMAIntEn;
       uint32_t RESERVED3[2];
  volatile const uint32_t USBEoTIntSt;
  volatile uint32_t USBEoTIntClr;
  volatile uint32_t USBEoTIntSet;
  volatile const uint32_t USBNDDRIntSt;
  volatile uint32_t USBNDDRIntClr;
  volatile uint32_t USBNDDRIntSet;
  volatile const uint32_t USBSysErrIntSt;
  volatile uint32_t USBSysErrIntClr;
  volatile uint32_t USBSysErrIntSet;
       uint32_t RESERVED4[15];

  union {
  volatile const uint32_t I2C_RX;
  volatile uint32_t I2C_TX;
  };
  volatile const uint32_t I2C_STS;
  volatile uint32_t I2C_CTL;
  volatile uint32_t I2C_CLKHI;
  volatile uint32_t I2C_CLKLO;
       uint32_t RESERVED5[824];

  union {
  volatile uint32_t USBClkCtrl;
  volatile uint32_t OTGClkCtrl;
  };
  union {
  volatile const uint32_t USBClkSt;
  volatile const uint32_t OTGClkSt;
  };
} LPC_USB_TypeDef;



typedef struct
{
  volatile uint32_t MAC1;
  volatile uint32_t MAC2;
  volatile uint32_t IPGT;
  volatile uint32_t IPGR;
  volatile uint32_t CLRT;
  volatile uint32_t MAXF;
  volatile uint32_t SUPP;
  volatile uint32_t TEST;
  volatile uint32_t MCFG;
  volatile uint32_t MCMD;
  volatile uint32_t MADR;
  volatile uint32_t MWTD;
  volatile const uint32_t MRDD;
  volatile const uint32_t MIND;
       uint32_t RESERVED0[2];
  volatile uint32_t SA0;
  volatile uint32_t SA1;
  volatile uint32_t SA2;
       uint32_t RESERVED1[45];
  volatile uint32_t Command;
  volatile const uint32_t Status;
  volatile uint32_t RxDescriptor;
  volatile uint32_t RxStatus;
  volatile uint32_t RxDescriptorNumber;
  volatile const uint32_t RxProduceIndex;
  volatile uint32_t RxConsumeIndex;
  volatile uint32_t TxDescriptor;
  volatile uint32_t TxStatus;
  volatile uint32_t TxDescriptorNumber;
  volatile uint32_t TxProduceIndex;
  volatile const uint32_t TxConsumeIndex;
       uint32_t RESERVED2[10];
  volatile const uint32_t TSV0;
  volatile const uint32_t TSV1;
  volatile const uint32_t RSV;
       uint32_t RESERVED3[3];
  volatile uint32_t FlowControlCounter;
  volatile const uint32_t FlowControlStatus;
       uint32_t RESERVED4[34];
  volatile uint32_t RxFilterCtrl;
  volatile uint32_t RxFilterWoLStatus;
  volatile uint32_t RxFilterWoLClear;
       uint32_t RESERVED5;
  volatile uint32_t HashFilterL;
  volatile uint32_t HashFilterH;
       uint32_t RESERVED6[882];
  volatile const uint32_t IntStatus;
  volatile uint32_t IntEnable;
  volatile uint32_t IntClear;
  volatile uint32_t IntSet;
       uint32_t RESERVED7;
  volatile uint32_t PowerDown;
       uint32_t RESERVED8;
  volatile uint32_t Module_ID;
} LPC_EMAC_TypeDef;
# 5 "Source/lcd\\lcd.h" 2
# 1 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 1 3
# 40 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 3
  typedef __builtin_va_list va_list;
# 134 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 3
     typedef va_list __gnuc_va_list;
# 6 "Source/lcd\\lcd.h" 2


// Tablature space


// Atlas sprite coordinates
// Sprite name u v w h
# 25 "Source/lcd\\lcd.h"
// Table drawing elements (8x8)
// Element u v
# 35 "Source/lcd\\lcd.h"
// LCD interface pins
# 44 "Source/lcd\\lcd.h"
// LCD interface controls
# 53 "Source/lcd\\lcd.h"
// Display orientation


// Display resolution
# 69 "Source/lcd\\lcd.h"
// A color is but an a uint16_t in RGB565 format
typedef uint16_t color;

// LCD colors (RGB565)
# 99 "Source/lcd\\lcd.h"
// Initializes the LCD
void LcdInit(void);

// Clears the LCD
void LcdClear(color col);

// Gets LCD point
color LcdGetPoint(uint16_t x, uint16_t y);

// Sets LCD point
void LcdSetPoint(uint16_t x, uint16_t y, color col);

// Puts a char on the LCD
void LcdPutChar(uint16_t x, uint16_t y, char c, color fg, color bg);

// puts sprite on screen from atlas, 8x8.
// The macros above can be used as-is to provide u, v, w, h
void LcdPutSprite(
 uint16_t u, uint16_t v,
 uint16_t w, uint16_t h,
 int x, int y,
 color fg, color bg
);

// Puts a number on the LCD
uint16_t LcdPutNum(uint16_t x, uint16_t y, int num, color fg, color bg);

// Puts a string on the LCD
uint16_t LcdPutString(uint16_t x, uint16_t y, char* str, color fg, color bg);

// Minimal printf() on the LCD
// Supports escapes such as \t (single-line only), and printf() identifiers:
// - %s: strings
// - %c: chars
// - %d: numbers (always signed)
void LcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, ...);

// Same as the above function, but accepts a va_list
void vLcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, va_list args);

// Draws a rectangle on the LCD
void LcdRectangle(
    int x, int y,
    int w, int h,
    color fg, color bg
);
# 2 "Source/lcd/lcd_lib.c" 2
# 1 "Source/lcd\\atlas.h" 1


// Auto-generated by Scripts/Atlas/convert_atlas.py
// Original image path was atlas.bmp

// Width (in pixels) of atlas


// Height (in pixels) of atlas


// Color (black / white) information of sprites
static const uint8_t atlas_color[] = {
 0x00, 0x00, 0x00, 0x24, 0x38, 0x00, 0x00, 0x00, 0x1C, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x38, 0x77, 0x6C, 0x38, 0x46, 0x38, 0x38, 0x38, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0C, 0x7C, 0x1C, 0x7C, 0xFE, 0x1E, 0xFC, 0x3C, 0xFE, 0x7C, 0x7C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x7C,
 0x00, 0x7C, 0x77, 0x6C, 0x7C, 0xE6, 0x7C, 0x38, 0x38, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0C, 0xEE, 0x3C, 0xFE, 0xFE, 0x1E, 0xFC, 0x7C, 0xFE, 0xEE, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFE,
 0x00, 0x7C, 0x77, 0x7E, 0xFE, 0x4C, 0x6C, 0x38, 0x70, 0x1C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0xEE, 0x7C, 0xCE, 0x0E, 0x3E, 0xE0, 0xE0, 0x0E, 0xEE, 0xEE, 0x00, 0x00, 0x00, 0x00, 0x00, 0xEE,
 0x00, 0x7C, 0xEE, 0xFC, 0xE6, 0x0C, 0x6C, 0x70, 0x70, 0x1C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0xEE, 0x1C, 0x0E, 0x1C, 0x3E, 0xE0, 0xE0, 0x0E, 0xEE, 0xEE, 0x00, 0x00, 0x0E, 0x00, 0xE0, 0xEE,
 0x00, 0x7C, 0x66, 0x6C, 0xE0, 0x18, 0x38, 0x30, 0x70, 0x1C, 0x66, 0x38, 0x00, 0x00, 0x00, 0x38, 0xEE, 0x1C, 0x1C, 0x38, 0x7E, 0xF8, 0xFC, 0x1C, 0xEE, 0xEE, 0x38, 0x38, 0x1C, 0x7E, 0x70, 0x0E,
 0x00, 0x38, 0x00, 0x6C, 0xF0, 0x18, 0x76, 0x00, 0x70, 0x1C, 0x66, 0x38, 0x00, 0x00, 0x00, 0x30, 0xEE, 0x1C, 0x38, 0x38, 0x6E, 0xFC, 0xFE, 0x1C, 0x7C, 0xEE, 0x38, 0x38, 0x38, 0x7E, 0x38, 0x1C,
 0x00, 0x38, 0x00, 0x6C, 0x7C, 0x30, 0xDC, 0x00, 0x70, 0x1C, 0x3C, 0xFE, 0x00, 0xFE, 0x00, 0x30, 0xEE, 0x1C, 0x70, 0x1C, 0xEE, 0x0E, 0xEE, 0x38, 0x7C, 0xFE, 0x38, 0x38, 0x70, 0x7E, 0x1C, 0x1C,
 0x00, 0x38, 0x00, 0x7E, 0x1E, 0x30, 0xCC, 0x00, 0x70, 0x1C, 0xFF, 0xFE, 0x00, 0xFE, 0x00, 0x70, 0xEE, 0x1C, 0xE0, 0x0E, 0xFE, 0x0E, 0xEE, 0x38, 0xEE, 0x7E, 0x00, 0x00, 0xE0, 0x00, 0x0E, 0x38,
 0x00, 0x38, 0x00, 0xFC, 0x0E, 0x60, 0xCC, 0x00, 0x70, 0x1C, 0xFF, 0xFE, 0x00, 0xFE, 0x00, 0x60, 0xEE, 0x1C, 0xE0, 0x0E, 0xFE, 0x0E, 0xEE, 0x38, 0xEE, 0x0E, 0x00, 0x00, 0x70, 0x7E, 0x1C, 0x38,
 0x00, 0x00, 0x00, 0x6C, 0xCE, 0x64, 0xCC, 0x00, 0x70, 0x1C, 0x3C, 0x38, 0x38, 0x00, 0x38, 0x60, 0xEE, 0x1C, 0xE0, 0x0E, 0x0E, 0x0E, 0xEE, 0x38, 0xEE, 0x0E, 0x38, 0x38, 0x38, 0x7E, 0x38, 0x00,
 0x00, 0x38, 0x00, 0x6C, 0xFE, 0xCE, 0xFE, 0x00, 0x38, 0x38, 0x66, 0x38, 0x38, 0x00, 0x38, 0xC0, 0xEE, 0x1C, 0xFE, 0xFC, 0x0E, 0xFC, 0xFE, 0x38, 0xEE, 0x7C, 0x38, 0x38, 0x1C, 0x7E, 0x70, 0x38,
 0x00, 0x38, 0x00, 0x48, 0x7C, 0xC4, 0x76, 0x00, 0x38, 0x38, 0x66, 0x00, 0x38, 0x00, 0x38, 0xC0, 0x7C, 0x1C, 0xFE, 0xF8, 0x0E, 0xF8, 0x7C, 0x38, 0x7C, 0x78, 0x38, 0x38, 0x0E, 0x00, 0xE0, 0x38,
 0x00, 0x00, 0x00, 0x00, 0x38, 0x00, 0x00, 0x00, 0x1C, 0x70, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x10, 0x7C, 0x7C, 0xFC, 0x7E, 0x7E, 0x7C, 0xEE, 0x30, 0x0C, 0x6C, 0xE0, 0xC6, 0xCE, 0x7C, 0x7C, 0x7C, 0x7C, 0x7C, 0xFE, 0x6C, 0x6C, 0x6C, 0x6C, 0x6C, 0xFE, 0x3C, 0xC0, 0x3C, 0x10, 0x00,
 0x00, 0x38, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xEE, 0x38, 0x0E, 0xEE, 0xE0, 0xEE, 0xCE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xFE, 0x7C, 0xC0, 0x3E, 0x38, 0x00,
 0x7C, 0x7C, 0xEE, 0xEE, 0xEE, 0xE0, 0xE0, 0xEE, 0xEE, 0x38, 0x0E, 0xEE, 0xE0, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE6, 0x38, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0x0E, 0x60, 0x60, 0x06, 0x7C, 0x00,
 0xC6, 0xFE, 0xEE, 0xEE, 0xEE, 0xE0, 0xE0, 0xEE, 0xEE, 0x38, 0x0E, 0xEE, 0xE0, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x38, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0x1C, 0x60, 0x60, 0x06, 0xEE, 0x00,
 0xC6, 0xEE, 0xEE, 0xE0, 0xEE, 0xE0, 0xE0, 0xE0, 0xEE, 0x38, 0x0E, 0xEE, 0xE0, 0xFE, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x38, 0xEE, 0xEE, 0xFE, 0x7C, 0xEE, 0x1C, 0x60, 0x70, 0x06, 0x00, 0x00,
 0xDE, 0xEE, 0xFC, 0xE0, 0xEE, 0xF8, 0xF8, 0xE0, 0xFE, 0x38, 0x0E, 0xFC, 0xE0, 0xFE, 0xFE, 0xEE, 0xFE, 0xEE, 0xFC, 0x78, 0x38, 0xEE, 0xEE, 0xFE, 0x38, 0xFE, 0x38, 0x60, 0x30, 0x06, 0x00, 0x00,
 0xDE, 0xEE, 0xFC, 0xE0, 0xEE, 0xF8, 0xF8, 0xFE, 0xFE, 0x38, 0x0E, 0xFC, 0xE0, 0xFE, 0xFE, 0xEE, 0xFC, 0xEE, 0xFC, 0x3C, 0x38, 0xEE, 0xEE, 0xFE, 0x38, 0x7C, 0x38, 0x60, 0x30, 0x06, 0x00, 0x00,
 0xDE, 0xFE, 0xEE, 0xE0, 0xEE, 0xE0, 0xE0, 0xFE, 0xEE, 0x38, 0x6E, 0xEE, 0xE0, 0xEE, 0xFE, 0xEE, 0xE0, 0xEE, 0xEE, 0x0E, 0x38, 0xEE, 0xEE, 0xFE, 0x7C, 0x38, 0x70, 0x60, 0x38, 0x06, 0x00, 0x00,
 0xDC, 0xFE, 0xEE, 0xEE, 0xEE, 0xE0, 0xE0, 0xEE, 0xEE, 0x38, 0xEE, 0xEE, 0xE0, 0xEE, 0xEE, 0xEE, 0xE0, 0xEE, 0xEE, 0x0E, 0x38, 0xEE, 0xEE, 0xFE, 0xEE, 0x38, 0x70, 0x60, 0x18, 0x06, 0x00, 0x00,
 0xC0, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0xE0, 0xEE, 0xEE, 0x38, 0xEE, 0xEE, 0xE0, 0xEE, 0xEE, 0xEE, 0xE0, 0xFE, 0xEE, 0xCE, 0x38, 0xEE, 0x7C, 0xFE, 0xEE, 0x38, 0xE0, 0x60, 0x18, 0x06, 0x00, 0x00,
 0xC0, 0xEE, 0xFE, 0xFE, 0xFE, 0xFE, 0xE0, 0xFE, 0xEE, 0x38, 0xFE, 0xEE, 0xFE, 0xEE, 0xE6, 0xFE, 0xE0, 0xFE, 0xEE, 0xFE, 0x38, 0x7E, 0x38, 0xEE, 0xEE, 0x38, 0xFE, 0x7C, 0x0C, 0x3E, 0x00, 0x00,
 0x7C, 0x6C, 0x7C, 0x7C, 0xFC, 0x7E, 0xE0, 0x76, 0xEE, 0x38, 0x7C, 0xEE, 0x7E, 0xEE, 0xE6, 0x7C, 0x60, 0x7C, 0xEE, 0x7C, 0x38, 0x7C, 0x10, 0xC6, 0x6C, 0x38, 0xFE, 0x3C, 0x0C, 0x3C, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1E, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x30, 0x00, 0x60, 0x00, 0x0C, 0x00, 0x3C, 0x00, 0x60, 0x00, 0x00, 0x60, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1E, 0x38, 0x78, 0x00, 0x00,
 0x30, 0x00, 0xE0, 0x00, 0x0E, 0x00, 0x7E, 0x00, 0xE0, 0x30, 0x0E, 0xE0, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3E, 0x38, 0x7C, 0x00, 0x00,
 0x18, 0x00, 0xE0, 0x00, 0x0E, 0x00, 0x76, 0x00, 0xE0, 0x38, 0x0E, 0xE0, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x30, 0x38, 0x0C, 0x00, 0x00,
 0x00, 0x00, 0xE0, 0x00, 0x0E, 0x00, 0x70, 0x00, 0xE0, 0x00, 0x00, 0xE0, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x30, 0x38, 0x0C, 0x00, 0x00,
 0x00, 0x7C, 0xFC, 0x7C, 0x7E, 0x7C, 0xF8, 0x7C, 0xFC, 0x38, 0x0E, 0xEC, 0x38, 0xC6, 0xDC, 0x7C, 0x7C, 0x7C, 0x6E, 0x7C, 0xF8, 0x6C, 0x6C, 0x6C, 0x6C, 0x6C, 0xFC, 0x30, 0x38, 0x0C, 0x62, 0x00,
 0x00, 0x7E, 0xFE, 0xFE, 0xFE, 0xFE, 0xF8, 0xFE, 0xFE, 0x38, 0x0E, 0xEE, 0x38, 0xEE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFC, 0xF8, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xFC, 0x60, 0x00, 0x06, 0xF6, 0x00,
 0x00, 0x0E, 0xEE, 0xEE, 0xEE, 0xEE, 0x70, 0xEE, 0xEE, 0x38, 0x0E, 0xEE, 0x38, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xF0, 0xE0, 0x70, 0xEE, 0xEE, 0xEE, 0x7C, 0xEE, 0x1C, 0x60, 0x00, 0x06, 0xDE, 0x00,
 0x00, 0x7E, 0xEE, 0xE0, 0xEE, 0xFE, 0x70, 0xEE, 0xEE, 0x38, 0x0E, 0xFC, 0x38, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x78, 0x70, 0xEE, 0xEE, 0xFE, 0x38, 0xEE, 0x38, 0x30, 0x38, 0x0C, 0x8C, 0x00,
 0x00, 0xFE, 0xEE, 0xE0, 0xEE, 0xFE, 0x70, 0xEE, 0xEE, 0x38, 0x0E, 0xFC, 0x38, 0xFE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x3C, 0x70, 0xEE, 0xEE, 0xFE, 0x38, 0xEE, 0x70, 0x30, 0x38, 0x0C, 0x00, 0x00,
 0x00, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x70, 0xEE, 0xEE, 0x38, 0x0E, 0xEE, 0x38, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xE0, 0x0E, 0x76, 0xEE, 0x7C, 0xFE, 0x7C, 0xEE, 0xE0, 0x30, 0x38, 0x0C, 0x00, 0x00,
 0x00, 0xFE, 0xFE, 0xFE, 0xFE, 0xFC, 0x70, 0xEE, 0xEE, 0x38, 0x0E, 0xEE, 0x38, 0xEE, 0xEE, 0xFE, 0xFE, 0xFE, 0xE0, 0xFE, 0x7E, 0xFE, 0x38, 0xEE, 0xEE, 0xEE, 0xFC, 0x3E, 0x38, 0x7C, 0x00, 0x00,
 0x00, 0x7C, 0x7C, 0x7C, 0x7C, 0x7C, 0x70, 0x7E, 0x6C, 0x38, 0x0E, 0xEE, 0x18, 0xEE, 0xEE, 0x7C, 0xFC, 0x7E, 0xE0, 0xFC, 0x3C, 0x76, 0x10, 0xC6, 0x6C, 0x7E, 0xFC, 0x1E, 0x38, 0x78, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0E, 0x00, 0x00, 0x6E, 0x00, 0x00, 0x00, 0x00, 0x00, 0xE0, 0x0E, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0E, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x7E, 0x00, 0x00, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0xE0, 0x0E, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x7C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x7C, 0x00, 0x00, 0x7C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x03, 0xFC, 0x00, 0x03, 0xFC, 0x00, 0x03, 0xFC, 0x00, 0x03, 0xFC, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x00, 0x01, 0xC0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x06, 0xFE, 0x00, 0x06, 0xFE, 0x00, 0x06, 0xFE, 0x00, 0x04, 0xFE, 0x1C, 0x3F, 0xE3, 0xFC, 0x00, 0x00, 0x00, 0x00, 0x60, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x07, 0xC0, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x05, 0x7E, 0x1F, 0xFF, 0xFE, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x70, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x08, 0x20, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x06, 0x7E, 0x0F, 0xFF, 0xFF, 0xFE, 0x03, 0x00, 0x00, 0x03, 0x38, 0x00, 0x01, 0xCC, 0x03, 0x80, 0x10, 0x10, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x00, 0x07, 0xFE, 0x07, 0xFF, 0xFF, 0xFE, 0x07, 0x00, 0x00, 0x07, 0x3C, 0x00, 0x01, 0xCC, 0x33, 0x80, 0x10, 0x10, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x07, 0xC0, 0x00, 0x07, 0xC0, 0x00, 0x07, 0xC0, 0x00, 0x07, 0xC0, 0x03, 0xFF, 0xFF, 0xFE, 0x0F, 0x80, 0x00, 0x0F, 0xBE, 0x00, 0x19, 0xCC, 0x33, 0x80, 0x10, 0x10, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x07, 0xF8, 0x00, 0x07, 0xF8, 0x00, 0x07, 0xF8, 0x00, 0x07, 0xF8, 0x01, 0xFF, 0xFF, 0xC0, 0x1F, 0x80, 0x00, 0x1F, 0xBF, 0x00, 0x19, 0xCC, 0x33, 0x98, 0x10, 0x10, 0x00, 0x00, 0x00, 0x00,
 0x10, 0x0F, 0x80, 0x10, 0x0F, 0x80, 0x10, 0x0F, 0x80, 0x10, 0x0F, 0x80, 0x00, 0xFF, 0xF3, 0xF8, 0x3F, 0xFF, 0x00, 0x3F, 0xFF, 0x00, 0x19, 0xCC, 0x33, 0x98, 0x10, 0x10, 0x00, 0x00, 0x00, 0x00,
 0x10, 0x1F, 0x80, 0x10, 0x1F, 0x80, 0x10, 0x1F, 0x80, 0x10, 0x1F, 0x80, 0x00, 0x7F, 0xF0, 0x00, 0x00, 0xFF, 0x80, 0x00, 0xFF, 0x80, 0x19, 0xCC, 0x33, 0x98, 0x08, 0x20, 0x00, 0x00, 0x00, 0x00,
 0x18, 0x7F, 0xE0, 0x18, 0x7F, 0xE0, 0x18, 0x7F, 0xE0, 0x18, 0x7F, 0xE0, 0x00, 0x4E, 0x20, 0x00, 0x00, 0x7F, 0xFE, 0x00, 0x7F, 0xFE, 0x19, 0xCC, 0x33, 0x98, 0x07, 0xC0, 0x00, 0x00, 0x00, 0x00,
 0x1C, 0xFF, 0xA0, 0x1C, 0xFF, 0xA0, 0x1C, 0xFF, 0xA0, 0x1C, 0xFF, 0xA0, 0x00, 0x6C, 0x30, 0x00, 0x00, 0x3F, 0xF0, 0x00, 0x3F, 0xF0, 0x19, 0xFC, 0x33, 0x98, 0x05, 0x40, 0x00, 0x00, 0x00, 0x00,
 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x00, 0x08, 0x00, 0x00, 0x00, 0x3F, 0xFC, 0x00, 0x1F, 0xFC, 0x19, 0xF8, 0x3F, 0x98, 0x02, 0x80, 0x00, 0x00, 0x00, 0x00,
 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x1F, 0xFF, 0x80, 0x00, 0x0C, 0x00, 0x00, 0x00, 0x3F, 0xE0, 0x00, 0x0F, 0xE0, 0x19, 0xF0, 0x1F, 0x98, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x0F, 0xFF, 0x80, 0x0F, 0xFF, 0x80, 0x0F, 0xFF, 0x80, 0x0F, 0xFF, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3C, 0x00, 0x00, 0x00, 0x00, 0x1F, 0xC0, 0x0F, 0x98, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x07, 0xFF, 0x00, 0x07, 0xFF, 0x00, 0x07, 0xFF, 0x00, 0x07, 0xFF, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x38, 0x00, 0x00, 0x00, 0x00, 0x0F, 0xC0, 0x03, 0xF8, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x03, 0xFE, 0x00, 0x03, 0xFE, 0x00, 0x03, 0xFE, 0x00, 0x03, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0xF0, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x01, 0xFC, 0x00, 0x01, 0xFC, 0x00, 0x01, 0xFC, 0x00, 0x01, 0xFC, 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0xEC, 0x00, 0x00, 0xE7, 0x00, 0x00, 0xCC, 0x00, 0x00, 0xEC, 0x00, 0x0E, 0x1F, 0xE3, 0xFC, 0x00, 0x20, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0xFF, 0xFF, 0x00, 0x00, 0x00,
 0x00, 0xC4, 0x00, 0x00, 0xC0, 0x00, 0x00, 0x64, 0x00, 0x00, 0xC4, 0x00, 0x0F, 0xFF, 0xFE, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0x55, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x84, 0x00, 0x00, 0x80, 0x00, 0x00, 0x04, 0x00, 0x00, 0x84, 0x00, 0x07, 0xFF, 0xFF, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0xAA, 0x00, 0x00, 0x00, 0x00,
 0x00, 0xC6, 0x00, 0x00, 0xC0, 0x00, 0x00, 0x06, 0x00, 0x00, 0xC6, 0x00, 0x03, 0xFF, 0xFF, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xFF, 0xFF, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xC0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFC, 0x01, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0x7F, 0xF3, 0xF8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xC0, 0x03, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3F, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0F, 0xE0, 0x1F, 0xC0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x70, 0x00, 0x00, 0x3C, 0x00, 0x07, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0xA0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x38, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
};
# 3 "Source/lcd/lcd_lib.c" 2
# 1 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stddef.h" 1 3
# 38 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stddef.h" 3
  typedef signed int ptrdiff_t;
# 53 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stddef.h" 3
    typedef unsigned int size_t;
# 71 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stddef.h" 3
      typedef unsigned short wchar_t;
# 4 "Source/lcd/lcd_lib.c" 2

// Mask for LCD data


// Configure LCD control pins
static void LcdConfig(void) {
    ((LPC_PINCON_TypeDef *) ((0x40000000UL) + 0x2C000) )->PINSEL1 &= ~0x03FFF000;
 ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIODIR |= 0x03F80000;
 ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = 0x03F80000;
}

// Send data to LCD
static void LcdSend(uint16_t data) {
 ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIODIR |= 0xFF;

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 21)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 21)));
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 19)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 19)));

    ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOCLR = 0xFF;
    ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOSET = data & 0xFF;

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 20)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 20)));
    ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 20)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 20)));

    ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOCLR = 0xFF;
    ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOSET = (data >> 8) & 0xFF;
}

// Approximate delay in cycles
static void WaitCycle(volatile int count) {
 while (count--);
}

// Read data from LCD
static uint16_t LcdRead(void) {
 uint16_t value;

 ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIODIR &= ~0xFF;

 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 21)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 21)));
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 19)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 19)));
 WaitCycle(30);

 value = ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOPIN0;

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 19)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 19)));
 WaitCycle(30);

 value = (value << 8) | ((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00040) )->FIOPIN0;

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 21)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 21)));

 return value;
}

// Write register index
static void LcdWriteIndex(uint16_t index) {
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 23)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 23)));
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 25)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 25)));

 LcdSend(index);
 WaitCycle(22);

 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 24)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 24)));
 WaitCycle(1);
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 24)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 24)));

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));
}

// Write register data
static void LcdWriteData(uint16_t data) {
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 23)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 23)));

 LcdSend(data);

 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 24)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 24)));
 WaitCycle(1);
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 24)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 24)));

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));
}

// Read register data
static uint16_t LcdReadData(void) {
 uint16_t value;

 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 23)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 23)));
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 24)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 24)));
 ((0) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 25)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 25)));

 value = LcdRead();

 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 25)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 25)));
 ((1) ? (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOSET = (1 << 22)) : (((LPC_GPIO_TypeDef *) ((0x2009C000UL) + 0x00000) )->FIOCLR = (1 << 22)));

 return value;
}

// Write LCD register
static void LcdWriteReg(uint16_t reg, uint16_t value) {
 LcdWriteIndex(reg);
 LcdWriteData(value);
}

// Read LCD register
static uint16_t LcdReadReg(uint16_t reg) {
 LcdWriteIndex(reg);
 return LcdReadData();
}

// Set LCD cursor position
static void LcdSetCursor(uint16_t x, uint16_t y) {
 LcdWriteReg(0x0020, x);
 LcdWriteReg(0x0021, y);
}

// Approximate delay in milliseconds
static void WaitMs(uint16_t ms) {
 volatile uint16_t i;
 volatile uint16_t j;

 for (i = 0; i < ms; i++) {
  for (j = 0; j < 1141; j++);
 }
}

void LcdInit(void) {
 uint16_t deviceCode;

 // Configure LCD control pins
 LcdConfig();
 WaitMs(100);

 // Get device code
 deviceCode = LcdReadReg(0x0000);

 // Ensure device code matches
 if(deviceCode != 0x9325 && deviceCode != 0x9328) return;

 // Setup LCD
 LcdWriteReg(0x00E7, 0x0010);
 LcdWriteReg(0x0000, 0x0001);
 LcdWriteReg(0x0001, 0x0100);
 LcdWriteReg(0x0002, 0x0700);
 LcdWriteReg(0x0003, 0x1030);
 LcdWriteReg(0x0004, 0x0000);
 LcdWriteReg(0x0008, 0x0207);
 LcdWriteReg(0x0009, 0x0000);
 LcdWriteReg(0x000A, 0x0000);
 LcdWriteReg(0x000C, 0x0001);
 LcdWriteReg(0x000D, 0x0000);
 LcdWriteReg(0x000F, 0x0000);

 // Power-on sequence
 LcdWriteReg(0x0010, 0x0000);
 LcdWriteReg(0x0011, 0x0007);
 LcdWriteReg(0x0012, 0x0000);
 LcdWriteReg(0x0013, 0x0000);
 WaitMs(50);

 LcdWriteReg(0x0010, 0x1590);
 LcdWriteReg(0x0011, 0x0227);
 WaitMs(50);

 LcdWriteReg(0x0012, 0x009C);
 WaitMs(50);

 LcdWriteReg(0x0013, 0x1900);
 LcdWriteReg(0x0029, 0x0023);
 LcdWriteReg(0x002B, 0x000E);
 WaitMs(50);

 LcdWriteReg(0x0020, 0x0000);
 LcdWriteReg(0x0021, 0x0000);
 WaitMs(50);

 // Display configuration
 LcdWriteReg(0x0030, 0x0007);
 LcdWriteReg(0x0031, 0x0707);
 LcdWriteReg(0x0032, 0x0006);
 LcdWriteReg(0x0035, 0x0704);
 LcdWriteReg(0x0036, 0x1F04);
 LcdWriteReg(0x0037, 0x0004);
 LcdWriteReg(0x0038, 0x0000);
 LcdWriteReg(0x0039, 0x0706);
 LcdWriteReg(0x003C, 0x0701);
 LcdWriteReg(0x003D, 0x000F);
 WaitMs(50);

 // Display window
 LcdWriteReg(0x0050, 0x0000);
 LcdWriteReg(0x0051, 0x00EF);
 LcdWriteReg(0x0052, 0x0000);
 LcdWriteReg(0x0053, 0x013F);

 LcdWriteReg(0x0060, 0xA700);
 LcdWriteReg(0x0061, 0x0001);
 LcdWriteReg(0x006A, 0x0000);

 // Panel control
 LcdWriteReg(0x0080, 0x0000);
 LcdWriteReg(0x0081, 0x0000);
 LcdWriteReg(0x0082, 0x0000);
 LcdWriteReg(0x0083, 0x0000);
 LcdWriteReg(0x0084, 0x0000);
 LcdWriteReg(0x0085, 0x0000);

 LcdWriteReg(0x0090, 0x0010);
 LcdWriteReg(0x0092, 0x0000);
 LcdWriteReg(0x0093, 0x0003);
 LcdWriteReg(0x0095, 0x0110);
 LcdWriteReg(0x0097, 0x0000);
 LcdWriteReg(0x0098, 0x0000);

 // Turn display on
 LcdWriteReg(0x0007, 0x0133);

 LcdWriteReg(0x0020, 0x0000);
 LcdWriteReg(0x0021, 0x0000);
}

void LcdClear(color col) {
 // Cursor to top
 LcdSetCursor(0,0);

 // Clear screen
 LcdWriteIndex(0x0022);
 uint32_t index;
 for(index = 0; index < 240 * 320; index++) {
  LcdWriteData(col);
 }
}

color LcdGetPoint(uint16_t x, uint16_t y) {
    // Cursor to point
    LcdSetCursor(x, y);

    // Read screen
 LcdWriteIndex(0x0022);
    color result;
    result = LcdReadData(); // empty first read
    result = LcdReadData();
    return result;
}

void LcdSetPoint(uint16_t x, uint16_t y, color col) {
    if(x >= 240 || y >= 320) return;

 LcdSetCursor(x, y);
 LcdWriteReg(0x0022, col);
}

// Struct for atlas color info
typedef struct {
 uint8_t color;
 // There used to be alpha info here
} AtlasRow;

// Gets 8-bit row from atlas
static AtlasRow GetAtlasRow(uint16_t u, uint16_t v) {
 size_t idx = u + v * (256 / 8);

 AtlasRow result;
 result.color = atlas_color[idx];
 return result;
}

// Gets character from atlas
static void GetAtlasCharacter(AtlasRow* buf, char c) {
 // Convert to range
 c -= 32;
 if(c < 0) return;

 size_t u = c % (256 / 8);
 size_t v = (c / (256 / 8)) * 16;

    int i;
 for(i = 0; i < 16; i++) {
  buf[i] = GetAtlasRow(u, v + i);
 }
}

// Gets sprite from atlas, 8x8
static void GetAtlasSprite(
 AtlasRow* buf,
 uint16_t u, uint16_t v,
 uint16_t w, uint16_t h
) {
 v *= 8;

 int x, y;
 size_t i = 0;
 for(x = 0; x < w; x++) {
  for(y = 0; y < h * 8; y++) {
   buf[i++] = GetAtlasRow(u + x, v + y);
  }
 }
}

// Faster row writer, uses auto advancement
static void LcdWriteRow(
    int x,
    int y,
    uint16_t width,
    const color* pixels
) {
    uint16_t i;
    uint16_t offset;

    // Early checks
    if (y < 0 || y >= 320 || x >= 240) return;

    // Clip left edge
    if (x < 0) {
        offset = -x;
        if (offset >= width) return;
        width -= offset;
        x = 0;
    }

    // Clip right edge
    if (x + width > 240)
        width = 240 - x;

    if (width == 0) return;

    LcdSetCursor(x, y);
    LcdWriteIndex(0x0022);

    for(i = 0; i < width; i++) {
        LcdWriteData(pixels[offset + i]);
    }
}

// Decodes an atlas row with transparency,
// foreground and background colors
static void LcdDecodeRow(
    color* dst,
    AtlasRow row,
    uint16_t width,
    color fg,
    color bg
) {
    uint16_t x;
    uint8_t mask;

    for(x = 0; x < width; x++) {
        mask = 1U << (7 - (x % 8));

        dst[x] = ((row.color & mask) ? fg : bg);
    }
}

void LcdPutChar(
    uint16_t x,
    uint16_t y,
    char c,
    color fg,
    color bg
) {
    AtlasRow char_buf[16];
    color pixels[8];
    uint16_t row;

    GetAtlasCharacter(char_buf, c);

    for(row = 0; row < 16; row++) {
        LcdDecodeRow(pixels, char_buf[row], 8, fg, bg);
        LcdWriteRow(x, y + row, 8, pixels);
    }
}

void LcdPutSprite(
    uint16_t u, uint16_t v,
    uint16_t w, uint16_t h,
    int x, int y,
    color fg, color bg
) {
    AtlasRow buf[w * h * 8];
    color pixels[w * 8];
    uint16_t row, col, bit;
    uint8_t mask;
    AtlasRow atlasRow;

    GetAtlasSprite(buf, u, v, w, h);

    for (row = 0; row < h * 8; row++) {
        for (col = 0; col < w; col++) {
            atlasRow = buf[col * h * 8 + row];

            for (bit = 0; bit < 8; bit++) {
                mask = 1U << (7 - bit);

                pixels[col * 8 + bit] = (atlasRow.color & mask) ? fg : bg;
            }
        }

        LcdWriteRow(x, y + row, w * 8, pixels);
    }
}

uint16_t LcdPutNum(uint16_t x, uint16_t y, int num, color fg, color bg) {
    if(num < 0) {
        LcdPutChar(x, y, '-', fg, bg);
        x += 8;

        num = -num;
    }

    char buf[16];
    int i = 0;
    do {
        buf[i++] = num % 10 + '0';
        num /= 10;
    } while(num);

    int j;
    for(j = i - 1; j >= 0; j--) {
        LcdPutChar(x, y, buf[j], fg, bg);
        x += 8;
    }

    return x;
}

uint16_t LcdPutString(uint16_t x, uint16_t y, char* str, color fg, color bg) {
    uint8_t c;

    // Print all characters
    while((c = *(str++))) {
        LcdPutChar(x, y, c, fg, bg);
        x += 8;
    }

    return x;
}

void vLcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, va_list args) {
      while(*fmt) {
  // handle escapes here
        switch(*fmt) {
            case '\t': {
                do {
                    LcdPutChar(x, y, ' ', fg, bg);
                    x += 8;
                } while((x / 8) % 5 != 0);

                fmt++;
                continue;
            }

            default:
                break;
        }

  // if not a printf() identifier, print character
        if(*fmt != '%') {
            LcdPutChar(x, y, *fmt++, fg, bg);
            x += 8;
            continue;
        }

        fmt++;

  // handle print identifiers here
        switch(*fmt++) {
            case 's': {
                char* str = __builtin_va_arg(args, char*);

                x = LcdPutString(x, y, str, fg, bg);
                break;
            }

            case 'c': {
                char c = (char)__builtin_va_arg(args, int);

                LcdPutChar(x, y, c, fg, bg);
                x += 8;
                break;
            }

            case 'd': {
                int num = __builtin_va_arg(args, int);

                x = LcdPutNum(x, y, num, fg, bg);
                break;
            }

            case '%':
                LcdPutChar(x, y, '%', fg, bg);
                x += 8;
                break;

            default:
                break;
        }
    }

    // Clear rest of line
    while(x < 240) {
        LcdPutChar(x, y, ' ', fg, bg);
        x += 8;
    }
}

void LcdPrintf(uint16_t x, uint16_t y, color fg, color bg, const char* fmt, ...) {
    va_list args;
    __builtin_va_start(args, fmt);

    vLcdPrintf(x, y, fg, bg, fmt, args);

    __builtin_va_end(args);
}

void LcdRectangle(
    int x, int y,
    int w, int h,
    color fg, color bg
) {
    int i, j;
    int tilesX, tilesY;

    if(w < 16 || h < 16) return;

    tilesX = (w - 16) / 8;
    tilesY = (h - 16) / 8;

    // Put corners
    LcdPutSprite(26, 6, 1,1, x, y, fg, bg);
    LcdPutSprite(27, 6, 1,1, x + w - 8, y, fg, bg);
    LcdPutSprite(26, 7, 1,1, x, y + h - 8, fg, bg);
    LcdPutSprite(27, 7, 1,1, x + w - 8, y + h - 8, fg, bg);

    // Put horizontal edges
    for(i = 0; i < tilesX; i++) {
        LcdPutSprite(28, 8, 1,1, x + 8 + i * 8, y, fg, bg);
        LcdPutSprite(27, 8, 1,1, x + 8 + i * 8, y + h - 8, fg, bg);
    }

    // Put vertical edges
    for(i = 0; i < tilesY; i++) {
        LcdPutSprite(26, 8, 1,1, x, y + 8 + i * 8, fg, bg);
        LcdPutSprite(26, 8, 1,1, x + w - 8, y + 8 + i * 8, fg, bg);
    }
}
