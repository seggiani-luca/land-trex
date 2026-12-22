# 1 "Source/main/main.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 404 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "Source/main/main.c" 2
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
# 2 "Source/main/main.c" 2
# 1 "./Source/led\\led.h" 1





// Initializes LEDs
void LedInit(void);

// Turns LED at index num, ON
void LedOn(unsigned int num);

// Turns LED at index num, OFF
void LedOff(unsigned int num);

// Turns all LEDs ON
void LedAllOn(void);

// Turns all LEDs, OFF
void LedAllOff(void);

// Outputs a character (8 bits) on LEDs
void LedOut(uint8_t value);
# 3 "Source/main/main.c" 2
# 1 "./Source/button\\button.h" 1



// Priority of button interrupts


// Initializes buttons
void ButtonInit(void);

// IRQ handler for EINT0 (button INT0)
void EINT0_IRQHandler(void);

// IRQ handler for EINT1 (button KEY1)
void EINT1_IRQHandler(void);

// IRQ handler for EINT2 (button KEY2)
void EINT2_IRQHandler(void);
# 4 "Source/main/main.c" 2
# 1 "./Source/timer\\timer.h" 1





// Number of timers


// Core frequency of timers


// Timer callback types
typedef enum {
    TIMER_REPEAT = 0,
    TIMER_ONE_TIME = 1,
    NUM_TIMER_TYPES
} TimerType;

// Type for timer callback
typedef void (*TimerCallback)(void);

// Initialize timer
void TimerInit(
    uint8_t timerNum,
    uint32_t timerPeriod, // in us
    TimerType type,
    TimerCallback cback
);

// Enable timer
void TimerEnable(uint8_t timerNum);

// Disable timer
void TimerDisable(uint8_t timerNum);

// Reset timer
void TimerReset(uint8_t timerNum);

// Timer interrupt handlers
void TIMER0_IRQHandler(void);
void TIMER1_IRQHandler(void);
void TIMER2_IRQHandler(void);
void TIMER3_IRQHandler(void);
# 5 "Source/main/main.c" 2
# 1 "./Source/rit\\rit.h" 1



// Core frequency of repetitive timer


// Priority of repetitive timer interrupt


// Period (in ms) of repetitive timer


// Initializes repetitive timer
uint32_t RitInit(uint32_t period);

// Enables repetitive timer
void RitEnable(void);

// Disables repetitive timer
void RitDisable(void);

// Resets repetitive timer
void RitReset(void);

// Repetitive timer interrupt handler
extern void RIT_IRQHandler (void);

// Source types for input callbacks
typedef enum {
    BUTTON_INT0 = 0,
    BUTTON_KEY1 = 1,
    BUTTON_KEY2 = 2,
    JOYSTICK_SELECT = 4,
    JOYSTICK_DOWN = 5,
    JOYSTICK_LEFT = 6,
    JOYSTICK_RIGHT = 7,
    JOYSTICK_UP = 8,
    NUM_INPUT_SOURCES
} InputSource;

// Event types for input callbacks
typedef enum {
    INPUT_PRESS = 0,
    INPUT_DOWN = 1,
    INPUT_RELEASE = 2,
    NUM_INPUT_TYPES
} InputType;

// Type for input callback
typedef void (*InputCallback)(uint32_t ticks);

// Set a callback for input, handled after debouncing
void RitSetInputCallback(
    InputCallback cback,
    InputSource source,
    InputType type
);
# 6 "Source/main/main.c" 2
# 1 "./Source/joystick\\joystick.h" 1



// Initialize joystick
void JoystickInit(void);
# 7 "Source/main/main.c" 2
# 1 "./Source/lcd\\lcd.h" 1




# 1 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 1 3
# 40 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 3
  typedef __builtin_va_list va_list;
# 134 "C:\\Users\\f515-ej011t\\AppData\\Local\\Keil_v5\\ARM\\ARMCLANG\\bin\\..\\include\\stdarg.h" 3
     typedef va_list __gnuc_va_list;
# 6 "./Source/lcd\\lcd.h" 2


// Tablature space


// Atlas sprite coordinates
// Sprite name u v w h
# 25 "./Source/lcd\\lcd.h"
// Table drawing elements (8x8)
// Element u v
# 35 "./Source/lcd\\lcd.h"
// LCD interface pins
# 44 "./Source/lcd\\lcd.h"
// LCD interface controls
# 53 "./Source/lcd\\lcd.h"
// Display orientation


// Display resolution
# 69 "./Source/lcd\\lcd.h"
// A color is but an a uint16_t in RGB565 format
typedef uint16_t color;

// LCD colors (RGB565)
# 99 "./Source/lcd\\lcd.h"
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
# 8 "Source/main/main.c" 2
# 1 "./Source/adc\\adc.h" 1



// Initializes ADC
void AdcInit(void);

// Starts an ADC conversion
void AdcStartConversion(void);

// ADC result bounds



// ADC result
extern volatile uint16_t AdcResult;

// ADC interrupt handler
void ADC_IRQHandler(void);
# 9 "Source/main/main.c" 2
# 1 "./Source/touch\\touch.h" 1






// Touch panel coordinates
typedef struct {
    uint16_t x;
    uint16_t y;
} Coordinate;

// Touch panel calibration matrix
typedef struct {
    long double An, Bn, Cn;
    long double Dn, En, Fn;
    long double Divider;
} Matrix;

// Calibration data
extern Coordinate ScreenSample[3];
extern Coordinate DisplaySample[3];
extern Matrix matrix;
extern Coordinate display;

// Calibration threshold


// Touch panel channels



// SPI status flags



// SPI clock divider (PCLK / CPSR)






// Touch panel interface




// Touch panel interrupt


// Initializes the touch panel
void TouchInit(void);

// Reads touch panel coordinates
Coordinate* TouchRead(void);

// Calibrates the touch panel
void TouchCalibrate(void);

// Sets the calibration matrix
uint8_t TouchSetCalibrationMatrix(
    Coordinate* displayPtr,
    Coordinate* screenPtr,
    Matrix* matrixPtr
);

// Converts screen coordinates to display coordinates
uint8_t TouchGetDisplayPoint(
    Coordinate* displayPtr,
    Coordinate* screenPtr,
    Matrix* matrixPtr
);

// Type for touch panel callback
typedef void (*TouchCallback)();

// Creates a button on the touch panel
void TouchButton(
    int x, int y,
    int w, int h,
    const char* label,
    color fg, color bg,
    TouchCallback cback
);
# 10 "Source/main/main.c" 2
# 1 "./Source/dac\\dac.h" 1





// Initializes the DAC
void DacInit(void);

// Writes value 0-1023 to DAC
void DacWrite(uint16_t val);

// Sample rate of DAC (in Hz)


// Type for audio sampler functions
typedef struct DacAudioChannel DacAudioChannel;
typedef uint32_t (*DacSampler)(DacAudioChannel* channel);

// Definition of settings per audio channel
typedef struct {
 // Normal channel settings
 uint32_t frequency; // in Hertz, below half the sampling rate to make Nyquist happy
 uint32_t velocity; // velocity, must be in range [0-1023]

 // Sampler-specific settings
 uint32_t pwm; // PWM of pulse wave, over 100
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


// Channel table
extern DacAudioChannel DacChannelTable[3];

// Possible affected values by note event





// Global volume divisor


// Definition of note event
typedef struct __attribute__((packed)) {
    uint16_t tick : 12;
    uint16_t channel: 2;
    uint16_t effect : 3;
    uint16_t value : 7;
} DacNoteEvent;

// Sentinel for end of sequence


// Update rate of DAC sequencer (in Hz)


// Channel designated to SFX


// A sequence is a series of note events
typedef DacNoteEvent* DacSequence;

// Callback for sequence playback
// Just call this in a timer at 22050 // not CD quality but low enough to keep the game code running and listen to the music
void DacSequenceCallback();

// Stops current DAC sequence
void DacSequenceStop();

// Sets current DAC sequence
void DacSetSequence(DacSequence sequence);

// Plays sound on top of music
void DacSoundEffect(DacSequence sequence);
# 11 "Source/main/main.c" 2
# 1 "./Source/dac\\sequence.h" 1


// Auto-generated by Scripts/Midi/convert_midi.py
// Sequences in this file are:
// Commando_High_Score.mid
// Monty_On_The_Run.mid
// The_M_U_L_E.mid

DacNoteEvent Commando_High_Score[] = {
    { 0 , 1 , 3 , 12 },
    { 0 , 2 , 3 , 25 },
    { 0 , 0 , 1 , 43 }, // Measure: 1, Beat: 1: Sixteenth: 1
    { 0 , 0 , 2 , 115 },
    { 0 , 2 , 1 , 55 },
    { 0 , 2 , 2 , 115 },
                                                        // Measure: 1, Beat: 1: Sixteenth: 2
    { 2 , 2 , 2 , 78 }, // Measure: 1, Beat: 1: Sixteenth: 3
                                                        // Measure: 1, Beat: 1: Sixteenth: 4
    { 4 , 0 , 2 , 0 }, // Measure: 1, Beat: 2: Sixteenth: 1
    { 4 , 2 , 1 , 62 },
    { 4 , 2 , 2 , 115 },
                                                        // Measure: 1, Beat: 2: Sixteenth: 2
    { 6 , 2 , 2 , 78 }, // Measure: 1, Beat: 2: Sixteenth: 3
                                                        // Measure: 1, Beat: 2: Sixteenth: 4
    { 8 , 0 , 1 , 55 }, // Measure: 1, Beat: 3: Sixteenth: 1
    { 8 , 0 , 2 , 115 },
    { 8 , 2 , 1 , 67 },
    { 8 , 2 , 2 , 115 },
    { 9 , 0 , 2 , 0 }, // Measure: 1, Beat: 3: Sixteenth: 2
    { 10 , 2 , 2 , 78 }, // Measure: 1, Beat: 3: Sixteenth: 3
                                                        // Measure: 1, Beat: 3: Sixteenth: 4
    { 12 , 0 , 1 , 43 }, // Measure: 1, Beat: 4: Sixteenth: 1
    { 12 , 0 , 2 , 115 },
    { 12 , 2 , 1 , 62 },
    { 12 , 2 , 2 , 115 },
                                                        // Measure: 1, Beat: 4: Sixteenth: 2
    { 14 , 0 , 2 , 0 }, // Measure: 1, Beat: 4: Sixteenth: 3
    { 14 , 2 , 2 , 78 },
                                                        // Measure: 1, Beat: 4: Sixteenth: 4
    { 16 , 0 , 2 , 115 }, // Measure: 2, Beat: 1: Sixteenth: 1
    { 16 , 2 , 1 , 67 },
    { 16 , 2 , 2 , 115 },
                                                        // Measure: 2, Beat: 1: Sixteenth: 2
    { 18 , 2 , 2 , 78 }, // Measure: 2, Beat: 1: Sixteenth: 3
                                                        // Measure: 2, Beat: 1: Sixteenth: 4
    { 20 , 0 , 2 , 0 }, // Measure: 2, Beat: 2: Sixteenth: 1
    { 20 , 2 , 2 , 115 },
                                                        // Measure: 2, Beat: 2: Sixteenth: 2
    { 22 , 2 , 2 , 78 }, // Measure: 2, Beat: 2: Sixteenth: 3
                                                        // Measure: 2, Beat: 2: Sixteenth: 4
    { 24 , 0 , 1 , 55 }, // Measure: 2, Beat: 3: Sixteenth: 1
    { 24 , 0 , 2 , 115 },
    { 24 , 2 , 1 , 62 },
    { 24 , 2 , 2 , 115 },
    { 25 , 0 , 2 , 0 }, // Measure: 2, Beat: 3: Sixteenth: 2
    { 26 , 2 , 2 , 78 }, // Measure: 2, Beat: 3: Sixteenth: 3
                                                        // Measure: 2, Beat: 3: Sixteenth: 4
    { 28 , 2 , 1 , 67 }, // Measure: 2, Beat: 4: Sixteenth: 1
    { 28 , 2 , 2 , 115 },
                                                        // Measure: 2, Beat: 4: Sixteenth: 2
    { 30 , 2 , 2 , 78 }, // Measure: 2, Beat: 4: Sixteenth: 3
                                                        // Measure: 2, Beat: 4: Sixteenth: 4
    { 32 , 0 , 1 , 43 }, // Measure: 3, Beat: 1: Sixteenth: 1
    { 32 , 0 , 2 , 115 },
    { 32 , 2 , 1 , 55 },
    { 32 , 2 , 2 , 115 },
                                                        // Measure: 3, Beat: 1: Sixteenth: 2
    { 34 , 2 , 2 , 78 }, // Measure: 3, Beat: 1: Sixteenth: 3
                                                        // Measure: 3, Beat: 1: Sixteenth: 4
    { 36 , 0 , 2 , 0 }, // Measure: 3, Beat: 2: Sixteenth: 1
    { 36 , 2 , 1 , 62 },
    { 36 , 2 , 2 , 115 },
                                                        // Measure: 3, Beat: 2: Sixteenth: 2
    { 38 , 2 , 2 , 78 }, // Measure: 3, Beat: 2: Sixteenth: 3
                                                        // Measure: 3, Beat: 2: Sixteenth: 4
    { 40 , 0 , 1 , 55 }, // Measure: 3, Beat: 3: Sixteenth: 1
    { 40 , 0 , 2 , 115 },
    { 40 , 2 , 1 , 67 },
    { 40 , 2 , 2 , 115 },
    { 41 , 0 , 2 , 0 }, // Measure: 3, Beat: 3: Sixteenth: 2
    { 42 , 2 , 2 , 78 }, // Measure: 3, Beat: 3: Sixteenth: 3
                                                        // Measure: 3, Beat: 3: Sixteenth: 4
    { 44 , 0 , 1 , 43 }, // Measure: 3, Beat: 4: Sixteenth: 1
    { 44 , 0 , 2 , 115 },
    { 44 , 2 , 1 , 62 },
    { 44 , 2 , 2 , 115 },
                                                        // Measure: 3, Beat: 4: Sixteenth: 2
    { 46 , 0 , 2 , 0 }, // Measure: 3, Beat: 4: Sixteenth: 3
    { 46 , 2 , 2 , 78 },
                                                        // Measure: 3, Beat: 4: Sixteenth: 4
    { 48 , 0 , 2 , 115 }, // Measure: 4, Beat: 1: Sixteenth: 1
    { 48 , 2 , 1 , 67 },
    { 48 , 2 , 2 , 115 },
                                                        // Measure: 4, Beat: 1: Sixteenth: 2
    { 50 , 2 , 2 , 78 }, // Measure: 4, Beat: 1: Sixteenth: 3
                                                        // Measure: 4, Beat: 1: Sixteenth: 4
    { 52 , 0 , 2 , 0 }, // Measure: 4, Beat: 2: Sixteenth: 1
    { 52 , 2 , 2 , 115 },
                                                        // Measure: 4, Beat: 2: Sixteenth: 2
    { 54 , 2 , 2 , 78 }, // Measure: 4, Beat: 2: Sixteenth: 3
                                                        // Measure: 4, Beat: 2: Sixteenth: 4
    { 56 , 0 , 1 , 55 }, // Measure: 4, Beat: 3: Sixteenth: 1
    { 56 , 0 , 2 , 115 },
    { 56 , 2 , 1 , 62 },
    { 56 , 2 , 2 , 115 },
    { 57 , 0 , 2 , 0 }, // Measure: 4, Beat: 3: Sixteenth: 2
    { 58 , 2 , 2 , 78 }, // Measure: 4, Beat: 3: Sixteenth: 3
                                                        // Measure: 4, Beat: 3: Sixteenth: 4
    { 60 , 2 , 1 , 67 }, // Measure: 4, Beat: 4: Sixteenth: 1
    { 60 , 2 , 2 , 115 },
                                                        // Measure: 4, Beat: 4: Sixteenth: 2
    { 62 , 2 , 2 , 78 }, // Measure: 4, Beat: 4: Sixteenth: 3
                                                        // Measure: 4, Beat: 4: Sixteenth: 4
    { 64 , 0 , 1 , 43 }, // Measure: 5, Beat: 1: Sixteenth: 1
    { 64 , 0 , 2 , 115 },
    { 64 , 1 , 1 , 95 },
    { 64 , 1 , 2 , 127 },
    { 64 , 2 , 1 , 55 },
    { 64 , 2 , 2 , 115 },
    { 65 , 1 , 1 , 83 }, // Measure: 5, Beat: 1: Sixteenth: 2
    { 66 , 2 , 2 , 78 }, // Measure: 5, Beat: 1: Sixteenth: 3
                                                        // Measure: 5, Beat: 1: Sixteenth: 4
    { 68 , 0 , 2 , 0 }, // Measure: 5, Beat: 2: Sixteenth: 1
    { 68 , 2 , 1 , 62 },
    { 68 , 2 , 2 , 115 },
                                                        // Measure: 5, Beat: 2: Sixteenth: 2
    { 70 , 2 , 2 , 78 }, // Measure: 5, Beat: 2: Sixteenth: 3
                                                        // Measure: 5, Beat: 2: Sixteenth: 4
    { 72 , 0 , 1 , 55 }, // Measure: 5, Beat: 3: Sixteenth: 1
    { 72 , 0 , 2 , 115 },
    { 72 , 2 , 1 , 67 },
    { 72 , 2 , 2 , 115 },
    { 73 , 0 , 2 , 0 }, // Measure: 5, Beat: 3: Sixteenth: 2
    { 74 , 2 , 2 , 78 }, // Measure: 5, Beat: 3: Sixteenth: 3
                                                        // Measure: 5, Beat: 3: Sixteenth: 4
    { 76 , 0 , 1 , 43 }, // Measure: 5, Beat: 4: Sixteenth: 1
    { 76 , 0 , 2 , 115 },
    { 76 , 2 , 1 , 62 },
    { 76 , 2 , 2 , 115 },
                                                        // Measure: 5, Beat: 4: Sixteenth: 2
    { 78 , 0 , 2 , 0 }, // Measure: 5, Beat: 4: Sixteenth: 3
    { 78 , 2 , 2 , 78 },
                                                        // Measure: 5, Beat: 4: Sixteenth: 4
    { 80 , 0 , 2 , 115 }, // Measure: 6, Beat: 1: Sixteenth: 1
    { 80 , 2 , 1 , 67 },
    { 80 , 2 , 2 , 115 },
                                                        // Measure: 6, Beat: 1: Sixteenth: 2
    { 82 , 2 , 2 , 78 }, // Measure: 6, Beat: 1: Sixteenth: 3
    { 83 , 0 , 2 , 0 }, // Measure: 6, Beat: 1: Sixteenth: 4
    { 84 , 0 , 2 , 115 }, // Measure: 6, Beat: 2: Sixteenth: 1
    { 84 , 2 , 2 , 115 },
                                                        // Measure: 6, Beat: 2: Sixteenth: 2
    { 86 , 0 , 2 , 0 }, // Measure: 6, Beat: 2: Sixteenth: 3
    { 86 , 2 , 2 , 78 },
                                                        // Measure: 6, Beat: 2: Sixteenth: 4
    { 88 , 0 , 1 , 55 }, // Measure: 6, Beat: 3: Sixteenth: 1
    { 88 , 0 , 2 , 115 },
    { 88 , 1 , 1 , 93 },
    { 88 , 2 , 1 , 62 },
    { 88 , 2 , 2 , 115 },
    { 89 , 0 , 2 , 0 }, // Measure: 6, Beat: 3: Sixteenth: 2
    { 89 , 1 , 1 , 81 },
    { 90 , 2 , 2 , 78 }, // Measure: 6, Beat: 3: Sixteenth: 3
                                                        // Measure: 6, Beat: 3: Sixteenth: 4
    { 92 , 0 , 1 , 43 }, // Measure: 6, Beat: 4: Sixteenth: 1
    { 92 , 0 , 2 , 115 },
    { 92 , 2 , 1 , 67 },
    { 92 , 2 , 2 , 115 },
                                                        // Measure: 6, Beat: 4: Sixteenth: 2
    { 94 , 0 , 2 , 0 }, // Measure: 6, Beat: 4: Sixteenth: 3
    { 94 , 2 , 2 , 78 },
                                                        // Measure: 6, Beat: 4: Sixteenth: 4
    { 96 , 0 , 1 , 41 }, // Measure: 7, Beat: 1: Sixteenth: 1
    { 96 , 0 , 2 , 115 },
    { 96 , 1 , 1 , 96 },
    { 96 , 2 , 1 , 53 },
    { 96 , 2 , 2 , 115 },
    { 97 , 1 , 1 , 84 }, // Measure: 7, Beat: 1: Sixteenth: 2
    { 98 , 2 , 2 , 78 }, // Measure: 7, Beat: 1: Sixteenth: 3
                                                        // Measure: 7, Beat: 1: Sixteenth: 4
    { 100 , 0 , 2 , 0 }, // Measure: 7, Beat: 2: Sixteenth: 1
    { 100 , 1 , 1 , 95 },
    { 100 , 2 , 1 , 62 },
    { 100 , 2 , 2 , 115 },
    { 101 , 1 , 1 , 83 }, // Measure: 7, Beat: 2: Sixteenth: 2
    { 102 , 2 , 2 , 78 }, // Measure: 7, Beat: 2: Sixteenth: 3
                                                        // Measure: 7, Beat: 2: Sixteenth: 4
    { 104 , 0 , 1 , 53 }, // Measure: 7, Beat: 3: Sixteenth: 1
    { 104 , 0 , 2 , 115 },
    { 104 , 2 , 1 , 67 },
    { 104 , 2 , 2 , 115 },
    { 105 , 0 , 2 , 0 }, // Measure: 7, Beat: 3: Sixteenth: 2
    { 106 , 2 , 2 , 78 }, // Measure: 7, Beat: 3: Sixteenth: 3
                                                        // Measure: 7, Beat: 3: Sixteenth: 4
    { 108 , 0 , 1 , 41 }, // Measure: 7, Beat: 4: Sixteenth: 1
    { 108 , 0 , 2 , 115 },
    { 108 , 1 , 1 , 93 },
    { 108 , 2 , 1 , 62 },
    { 108 , 2 , 2 , 115 },
    { 109 , 1 , 1 , 81 }, // Measure: 7, Beat: 4: Sixteenth: 2
    { 110 , 0 , 2 , 0 }, // Measure: 7, Beat: 4: Sixteenth: 3
    { 110 , 2 , 2 , 78 },
                                                        // Measure: 7, Beat: 4: Sixteenth: 4
    { 112 , 0 , 2 , 115 }, // Measure: 8, Beat: 1: Sixteenth: 1
    { 112 , 2 , 1 , 67 },
    { 112 , 2 , 2 , 115 },
                                                        // Measure: 8, Beat: 1: Sixteenth: 2
    { 114 , 2 , 2 , 78 }, // Measure: 8, Beat: 1: Sixteenth: 3
    { 115 , 0 , 2 , 0 }, // Measure: 8, Beat: 1: Sixteenth: 4
    { 116 , 0 , 2 , 115 }, // Measure: 8, Beat: 2: Sixteenth: 1
    { 116 , 2 , 2 , 115 },
                                                        // Measure: 8, Beat: 2: Sixteenth: 2
    { 118 , 0 , 2 , 0 }, // Measure: 8, Beat: 2: Sixteenth: 3
    { 118 , 2 , 2 , 78 },
                                                        // Measure: 8, Beat: 2: Sixteenth: 4
    { 120 , 0 , 1 , 53 }, // Measure: 8, Beat: 3: Sixteenth: 1
    { 120 , 0 , 2 , 115 },
    { 120 , 1 , 1 , 95 },
    { 120 , 2 , 1 , 62 },
    { 120 , 2 , 2 , 115 },
    { 121 , 0 , 2 , 0 }, // Measure: 8, Beat: 3: Sixteenth: 2
    { 121 , 1 , 1 , 83 },
    { 122 , 2 , 2 , 78 }, // Measure: 8, Beat: 3: Sixteenth: 3
                                                        // Measure: 8, Beat: 3: Sixteenth: 4
    { 124 , 0 , 1 , 41 }, // Measure: 8, Beat: 4: Sixteenth: 1
    { 124 , 0 , 2 , 115 },
    { 124 , 1 , 1 , 91 },
    { 124 , 2 , 1 , 67 },
    { 124 , 2 , 2 , 115 },
    { 125 , 1 , 1 , 79 }, // Measure: 8, Beat: 4: Sixteenth: 2
    { 126 , 0 , 2 , 0 }, // Measure: 8, Beat: 4: Sixteenth: 3
    { 126 , 2 , 2 , 78 },
                                                        // Measure: 8, Beat: 4: Sixteenth: 4
    { 128 , 0 , 1 , 36 }, // Measure: 9, Beat: 1: Sixteenth: 1
    { 128 , 0 , 2 , 115 },
    { 128 , 2 , 1 , 48 },
    { 128 , 2 , 2 , 115 },
                                                        // Measure: 9, Beat: 1: Sixteenth: 2
    { 130 , 2 , 2 , 78 }, // Measure: 9, Beat: 1: Sixteenth: 3
                                                        // Measure: 9, Beat: 1: Sixteenth: 4
    { 132 , 0 , 2 , 0 }, // Measure: 9, Beat: 2: Sixteenth: 1
    { 132 , 2 , 1 , 62 },
    { 132 , 2 , 2 , 115 },
                                                        // Measure: 9, Beat: 2: Sixteenth: 2
    { 134 , 2 , 2 , 78 }, // Measure: 9, Beat: 2: Sixteenth: 3
                                                        // Measure: 9, Beat: 2: Sixteenth: 4
    { 136 , 0 , 1 , 52 }, // Measure: 9, Beat: 3: Sixteenth: 1
    { 136 , 0 , 2 , 115 },
    { 136 , 2 , 1 , 67 },
    { 136 , 2 , 2 , 115 },
    { 137 , 0 , 2 , 0 }, // Measure: 9, Beat: 3: Sixteenth: 2
    { 138 , 2 , 2 , 78 }, // Measure: 9, Beat: 3: Sixteenth: 3
                                                        // Measure: 9, Beat: 3: Sixteenth: 4
    { 140 , 0 , 1 , 36 }, // Measure: 9, Beat: 4: Sixteenth: 1
    { 140 , 0 , 2 , 115 },
    { 140 , 2 , 1 , 62 },
    { 140 , 2 , 2 , 115 },
                                                        // Measure: 9, Beat: 4: Sixteenth: 2
    { 142 , 0 , 2 , 0 }, // Measure: 9, Beat: 4: Sixteenth: 3
    { 142 , 2 , 2 , 78 },
                                                        // Measure: 9, Beat: 4: Sixteenth: 4
    { 144 , 0 , 2 , 115 }, // Measure: 10, Beat: 1: Sixteenth: 1
    { 144 , 2 , 1 , 67 },
    { 144 , 2 , 2 , 115 },
                                                        // Measure: 10, Beat: 1: Sixteenth: 2
    { 146 , 2 , 2 , 78 }, // Measure: 10, Beat: 1: Sixteenth: 3
    { 147 , 0 , 2 , 0 }, // Measure: 10, Beat: 1: Sixteenth: 4
    { 148 , 0 , 2 , 115 }, // Measure: 10, Beat: 2: Sixteenth: 1
    { 148 , 2 , 2 , 115 },
                                                        // Measure: 10, Beat: 2: Sixteenth: 2
    { 150 , 0 , 2 , 0 }, // Measure: 10, Beat: 2: Sixteenth: 3
    { 150 , 2 , 2 , 78 },
                                                        // Measure: 10, Beat: 2: Sixteenth: 4
    { 152 , 0 , 1 , 52 }, // Measure: 10, Beat: 3: Sixteenth: 1
    { 152 , 0 , 2 , 115 },
    { 152 , 1 , 1 , 91 },
    { 152 , 2 , 1 , 62 },
    { 152 , 2 , 2 , 115 },
    { 153 , 0 , 2 , 0 }, // Measure: 10, Beat: 3: Sixteenth: 2
    { 153 , 1 , 1 , 79 },
    { 154 , 2 , 2 , 78 }, // Measure: 10, Beat: 3: Sixteenth: 3
                                                        // Measure: 10, Beat: 3: Sixteenth: 4
    { 156 , 0 , 1 , 36 }, // Measure: 10, Beat: 4: Sixteenth: 1
    { 156 , 0 , 2 , 115 },
    { 156 , 2 , 1 , 67 },
    { 156 , 2 , 2 , 115 },
                                                        // Measure: 10, Beat: 4: Sixteenth: 2
    { 158 , 0 , 2 , 0 }, // Measure: 10, Beat: 4: Sixteenth: 3
    { 158 , 2 , 2 , 78 },
                                                        // Measure: 10, Beat: 4: Sixteenth: 4
    { 160 , 0 , 1 , 38 }, // Measure: 11, Beat: 1: Sixteenth: 1
    { 160 , 0 , 2 , 115 },
    { 160 , 1 , 1 , 91 },
    { 160 , 2 , 1 , 50 },
    { 160 , 2 , 2 , 115 },
    { 161 , 1 , 1 , 79 }, // Measure: 11, Beat: 1: Sixteenth: 2
    { 162 , 2 , 2 , 78 }, // Measure: 11, Beat: 1: Sixteenth: 3
                                                        // Measure: 11, Beat: 1: Sixteenth: 4
    { 164 , 0 , 2 , 0 }, // Measure: 11, Beat: 2: Sixteenth: 1
    { 164 , 1 , 1 , 90 },
    { 164 , 2 , 1 , 62 },
    { 164 , 2 , 2 , 115 },
    { 165 , 1 , 1 , 78 }, // Measure: 11, Beat: 2: Sixteenth: 2
    { 166 , 2 , 2 , 78 }, // Measure: 11, Beat: 2: Sixteenth: 3
                                                        // Measure: 11, Beat: 2: Sixteenth: 4
    { 168 , 0 , 1 , 50 }, // Measure: 11, Beat: 3: Sixteenth: 1
    { 168 , 0 , 2 , 115 },
    { 168 , 2 , 1 , 67 },
    { 168 , 2 , 2 , 115 },
    { 169 , 0 , 2 , 0 }, // Measure: 11, Beat: 3: Sixteenth: 2
    { 170 , 2 , 2 , 78 }, // Measure: 11, Beat: 3: Sixteenth: 3
                                                        // Measure: 11, Beat: 3: Sixteenth: 4
    { 172 , 0 , 1 , 38 }, // Measure: 11, Beat: 4: Sixteenth: 1
    { 172 , 0 , 2 , 115 },
    { 172 , 1 , 1 , 88 },
    { 172 , 2 , 1 , 62 },
    { 172 , 2 , 2 , 115 },
    { 173 , 1 , 1 , 76 }, // Measure: 11, Beat: 4: Sixteenth: 2
    { 174 , 0 , 2 , 0 }, // Measure: 11, Beat: 4: Sixteenth: 3
    { 174 , 2 , 2 , 78 },
                                                        // Measure: 11, Beat: 4: Sixteenth: 4
    { 176 , 0 , 2 , 115 }, // Measure: 12, Beat: 1: Sixteenth: 1
    { 176 , 2 , 1 , 67 },
    { 176 , 2 , 2 , 115 },
                                                        // Measure: 12, Beat: 1: Sixteenth: 2
    { 178 , 2 , 2 , 78 }, // Measure: 12, Beat: 1: Sixteenth: 3
    { 179 , 0 , 2 , 0 }, // Measure: 12, Beat: 1: Sixteenth: 4
    { 180 , 0 , 2 , 115 }, // Measure: 12, Beat: 2: Sixteenth: 1
    { 180 , 2 , 2 , 115 },
                                                        // Measure: 12, Beat: 2: Sixteenth: 2
    { 182 , 0 , 2 , 0 }, // Measure: 12, Beat: 2: Sixteenth: 3
    { 182 , 2 , 2 , 78 },
                                                        // Measure: 12, Beat: 2: Sixteenth: 4
    { 184 , 0 , 1 , 50 }, // Measure: 12, Beat: 3: Sixteenth: 1
    { 184 , 0 , 2 , 115 },
    { 184 , 1 , 1 , 91 },
    { 184 , 2 , 1 , 62 },
    { 184 , 2 , 2 , 115 },
    { 185 , 0 , 2 , 0 }, // Measure: 12, Beat: 3: Sixteenth: 2
    { 185 , 1 , 1 , 79 },
    { 186 , 2 , 2 , 78 }, // Measure: 12, Beat: 3: Sixteenth: 3
                                                        // Measure: 12, Beat: 3: Sixteenth: 4
    { 188 , 0 , 1 , 38 }, // Measure: 12, Beat: 4: Sixteenth: 1
    { 188 , 0 , 2 , 115 },
    { 188 , 1 , 1 , 93 },
    { 188 , 2 , 1 , 67 },
    { 188 , 2 , 2 , 115 },
    { 189 , 1 , 1 , 81 }, // Measure: 12, Beat: 4: Sixteenth: 2
    { 190 , 0 , 2 , 0 }, // Measure: 12, Beat: 4: Sixteenth: 3
    { 190 , 2 , 2 , 78 },
                                                        // Measure: 12, Beat: 4: Sixteenth: 4
    { 192 , 0 , 1 , 43 }, // Measure: 13, Beat: 1: Sixteenth: 1
    { 192 , 0 , 2 , 115 },
    { 192 , 1 , 1 , 95 },
    { 192 , 2 , 1 , 55 },
    { 192 , 2 , 2 , 115 },
    { 193 , 1 , 1 , 83 }, // Measure: 13, Beat: 1: Sixteenth: 2
    { 194 , 2 , 2 , 78 }, // Measure: 13, Beat: 1: Sixteenth: 3
                                                        // Measure: 13, Beat: 1: Sixteenth: 4
    { 196 , 0 , 2 , 0 }, // Measure: 13, Beat: 2: Sixteenth: 1
    { 196 , 2 , 1 , 62 },
    { 196 , 2 , 2 , 115 },
                                                        // Measure: 13, Beat: 2: Sixteenth: 2
    { 198 , 2 , 2 , 78 }, // Measure: 13, Beat: 2: Sixteenth: 3
                                                        // Measure: 13, Beat: 2: Sixteenth: 4
    { 200 , 0 , 1 , 55 }, // Measure: 13, Beat: 3: Sixteenth: 1
    { 200 , 0 , 2 , 115 },
    { 200 , 2 , 1 , 67 },
    { 200 , 2 , 2 , 115 },
    { 201 , 0 , 2 , 0 }, // Measure: 13, Beat: 3: Sixteenth: 2
    { 202 , 2 , 2 , 78 }, // Measure: 13, Beat: 3: Sixteenth: 3
                                                        // Measure: 13, Beat: 3: Sixteenth: 4
    { 204 , 0 , 1 , 43 }, // Measure: 13, Beat: 4: Sixteenth: 1
    { 204 , 0 , 2 , 115 },
    { 204 , 2 , 1 , 62 },
    { 204 , 2 , 2 , 115 },
                                                        // Measure: 13, Beat: 4: Sixteenth: 2
    { 206 , 0 , 2 , 0 }, // Measure: 13, Beat: 4: Sixteenth: 3
    { 206 , 2 , 2 , 78 },
                                                        // Measure: 13, Beat: 4: Sixteenth: 4
    { 208 , 0 , 2 , 115 }, // Measure: 14, Beat: 1: Sixteenth: 1
    { 208 , 2 , 1 , 67 },
    { 208 , 2 , 2 , 115 },
                                                        // Measure: 14, Beat: 1: Sixteenth: 2
    { 210 , 2 , 2 , 78 }, // Measure: 14, Beat: 1: Sixteenth: 3
    { 211 , 0 , 2 , 0 }, // Measure: 14, Beat: 1: Sixteenth: 4
    { 212 , 0 , 2 , 115 }, // Measure: 14, Beat: 2: Sixteenth: 1
    { 212 , 2 , 2 , 115 },
                                                        // Measure: 14, Beat: 2: Sixteenth: 2
    { 214 , 0 , 2 , 0 }, // Measure: 14, Beat: 2: Sixteenth: 3
    { 214 , 2 , 2 , 78 },
                                                        // Measure: 14, Beat: 2: Sixteenth: 4
    { 216 , 0 , 1 , 55 }, // Measure: 14, Beat: 3: Sixteenth: 1
    { 216 , 0 , 2 , 115 },
    { 216 , 1 , 1 , 93 },
    { 216 , 2 , 1 , 62 },
    { 216 , 2 , 2 , 115 },
    { 217 , 0 , 2 , 0 }, // Measure: 14, Beat: 3: Sixteenth: 2
    { 217 , 1 , 1 , 81 },
    { 218 , 2 , 2 , 78 }, // Measure: 14, Beat: 3: Sixteenth: 3
                                                        // Measure: 14, Beat: 3: Sixteenth: 4
    { 220 , 0 , 1 , 43 }, // Measure: 14, Beat: 4: Sixteenth: 1
    { 220 , 0 , 2 , 115 },
    { 220 , 2 , 1 , 67 },
    { 220 , 2 , 2 , 115 },
                                                        // Measure: 14, Beat: 4: Sixteenth: 2
    { 222 , 0 , 2 , 0 }, // Measure: 14, Beat: 4: Sixteenth: 3
    { 222 , 2 , 2 , 78 },
                                                        // Measure: 14, Beat: 4: Sixteenth: 4
    { 224 , 0 , 1 , 41 }, // Measure: 15, Beat: 1: Sixteenth: 1
    { 224 , 0 , 2 , 115 },
    { 224 , 1 , 1 , 96 },
    { 224 , 2 , 1 , 53 },
    { 224 , 2 , 2 , 115 },
    { 225 , 1 , 1 , 84 }, // Measure: 15, Beat: 1: Sixteenth: 2
    { 226 , 2 , 2 , 78 }, // Measure: 15, Beat: 1: Sixteenth: 3
                                                        // Measure: 15, Beat: 1: Sixteenth: 4
    { 228 , 0 , 2 , 0 }, // Measure: 15, Beat: 2: Sixteenth: 1
    { 228 , 1 , 1 , 95 },
    { 228 , 2 , 1 , 62 },
    { 228 , 2 , 2 , 115 },
    { 229 , 1 , 1 , 83 }, // Measure: 15, Beat: 2: Sixteenth: 2
    { 230 , 2 , 2 , 78 }, // Measure: 15, Beat: 2: Sixteenth: 3
                                                        // Measure: 15, Beat: 2: Sixteenth: 4
    { 232 , 0 , 1 , 53 }, // Measure: 15, Beat: 3: Sixteenth: 1
    { 232 , 0 , 2 , 115 },
    { 232 , 2 , 1 , 67 },
    { 232 , 2 , 2 , 115 },
    { 233 , 0 , 2 , 0 }, // Measure: 15, Beat: 3: Sixteenth: 2
    { 234 , 2 , 2 , 78 }, // Measure: 15, Beat: 3: Sixteenth: 3
                                                        // Measure: 15, Beat: 3: Sixteenth: 4
    { 236 , 0 , 1 , 41 }, // Measure: 15, Beat: 4: Sixteenth: 1
    { 236 , 0 , 2 , 115 },
    { 236 , 1 , 1 , 93 },
    { 236 , 2 , 1 , 62 },
    { 236 , 2 , 2 , 115 },
    { 237 , 1 , 1 , 81 }, // Measure: 15, Beat: 4: Sixteenth: 2
    { 238 , 0 , 2 , 0 }, // Measure: 15, Beat: 4: Sixteenth: 3
    { 238 , 2 , 2 , 78 },
                                                        // Measure: 15, Beat: 4: Sixteenth: 4
    { 240 , 0 , 2 , 115 }, // Measure: 16, Beat: 1: Sixteenth: 1
    { 240 , 2 , 1 , 67 },
    { 240 , 2 , 2 , 115 },
                                                        // Measure: 16, Beat: 1: Sixteenth: 2
    { 242 , 2 , 2 , 78 }, // Measure: 16, Beat: 1: Sixteenth: 3
    { 243 , 0 , 2 , 0 }, // Measure: 16, Beat: 1: Sixteenth: 4
    { 244 , 0 , 2 , 115 }, // Measure: 16, Beat: 2: Sixteenth: 1
    { 244 , 2 , 2 , 115 },
                                                        // Measure: 16, Beat: 2: Sixteenth: 2
    { 246 , 0 , 2 , 0 }, // Measure: 16, Beat: 2: Sixteenth: 3
    { 246 , 2 , 2 , 78 },
                                                        // Measure: 16, Beat: 2: Sixteenth: 4
    { 248 , 0 , 1 , 53 }, // Measure: 16, Beat: 3: Sixteenth: 1
    { 248 , 0 , 2 , 115 },
    { 248 , 1 , 1 , 95 },
    { 248 , 2 , 1 , 62 },
    { 248 , 2 , 2 , 115 },
    { 249 , 0 , 2 , 0 }, // Measure: 16, Beat: 3: Sixteenth: 2
    { 249 , 1 , 1 , 83 },
    { 250 , 2 , 2 , 78 }, // Measure: 16, Beat: 3: Sixteenth: 3
                                                        // Measure: 16, Beat: 3: Sixteenth: 4
    { 252 , 0 , 1 , 41 }, // Measure: 16, Beat: 4: Sixteenth: 1
    { 252 , 0 , 2 , 115 },
    { 252 , 1 , 1 , 91 },
    { 252 , 2 , 1 , 67 },
    { 252 , 2 , 2 , 115 },
    { 253 , 1 , 1 , 79 }, // Measure: 16, Beat: 4: Sixteenth: 2
    { 254 , 0 , 2 , 0 }, // Measure: 16, Beat: 4: Sixteenth: 3
    { 254 , 2 , 2 , 78 },
                                                        // Measure: 16, Beat: 4: Sixteenth: 4
    { 256 , 0 , 1 , 36 }, // Measure: 17, Beat: 1: Sixteenth: 1
    { 256 , 0 , 2 , 115 },
    { 256 , 2 , 1 , 48 },
    { 256 , 2 , 2 , 115 },
                                                        // Measure: 17, Beat: 1: Sixteenth: 2
    { 258 , 2 , 2 , 78 }, // Measure: 17, Beat: 1: Sixteenth: 3
                                                        // Measure: 17, Beat: 1: Sixteenth: 4
    { 260 , 0 , 2 , 0 }, // Measure: 17, Beat: 2: Sixteenth: 1
    { 260 , 2 , 1 , 62 },
    { 260 , 2 , 2 , 115 },
                                                        // Measure: 17, Beat: 2: Sixteenth: 2
    { 262 , 2 , 2 , 78 }, // Measure: 17, Beat: 2: Sixteenth: 3
                                                        // Measure: 17, Beat: 2: Sixteenth: 4
    { 264 , 0 , 1 , 52 }, // Measure: 17, Beat: 3: Sixteenth: 1
    { 264 , 0 , 2 , 115 },
    { 264 , 2 , 1 , 67 },
    { 264 , 2 , 2 , 115 },
    { 265 , 0 , 2 , 0 }, // Measure: 17, Beat: 3: Sixteenth: 2
    { 266 , 2 , 2 , 78 }, // Measure: 17, Beat: 3: Sixteenth: 3
                                                        // Measure: 17, Beat: 3: Sixteenth: 4
    { 268 , 0 , 1 , 36 }, // Measure: 17, Beat: 4: Sixteenth: 1
    { 268 , 0 , 2 , 115 },
    { 268 , 2 , 1 , 62 },
    { 268 , 2 , 2 , 115 },
                                                        // Measure: 17, Beat: 4: Sixteenth: 2
    { 270 , 0 , 2 , 0 }, // Measure: 17, Beat: 4: Sixteenth: 3
    { 270 , 2 , 2 , 78 },
                                                        // Measure: 17, Beat: 4: Sixteenth: 4
    { 272 , 0 , 2 , 115 }, // Measure: 18, Beat: 1: Sixteenth: 1
    { 272 , 2 , 1 , 67 },
    { 272 , 2 , 2 , 115 },
                                                        // Measure: 18, Beat: 1: Sixteenth: 2
    { 274 , 2 , 2 , 78 }, // Measure: 18, Beat: 1: Sixteenth: 3
    { 275 , 0 , 2 , 0 }, // Measure: 18, Beat: 1: Sixteenth: 4
    { 276 , 0 , 2 , 115 }, // Measure: 18, Beat: 2: Sixteenth: 1
    { 276 , 2 , 2 , 115 },
                                                        // Measure: 18, Beat: 2: Sixteenth: 2
    { 278 , 0 , 2 , 0 }, // Measure: 18, Beat: 2: Sixteenth: 3
    { 278 , 2 , 2 , 78 },
                                                        // Measure: 18, Beat: 2: Sixteenth: 4
    { 280 , 0 , 1 , 52 }, // Measure: 18, Beat: 3: Sixteenth: 1
    { 280 , 0 , 2 , 115 },
    { 280 , 1 , 1 , 91 },
    { 280 , 2 , 1 , 62 },
    { 280 , 2 , 2 , 115 },
    { 281 , 0 , 2 , 0 }, // Measure: 18, Beat: 3: Sixteenth: 2
    { 281 , 1 , 1 , 79 },
    { 282 , 2 , 2 , 78 }, // Measure: 18, Beat: 3: Sixteenth: 3
                                                        // Measure: 18, Beat: 3: Sixteenth: 4
    { 284 , 0 , 1 , 36 }, // Measure: 18, Beat: 4: Sixteenth: 1
    { 284 , 0 , 2 , 115 },
    { 284 , 2 , 1 , 67 },
    { 284 , 2 , 2 , 115 },
                                                        // Measure: 18, Beat: 4: Sixteenth: 2
    { 286 , 0 , 2 , 0 }, // Measure: 18, Beat: 4: Sixteenth: 3
    { 286 , 2 , 2 , 78 },
                                                        // Measure: 18, Beat: 4: Sixteenth: 4
    { 288 , 0 , 1 , 38 }, // Measure: 19, Beat: 1: Sixteenth: 1
    { 288 , 0 , 2 , 115 },
    { 288 , 1 , 1 , 91 },
    { 288 , 2 , 1 , 50 },
    { 288 , 2 , 2 , 115 },
    { 289 , 1 , 1 , 79 }, // Measure: 19, Beat: 1: Sixteenth: 2
    { 290 , 2 , 2 , 78 }, // Measure: 19, Beat: 1: Sixteenth: 3
                                                        // Measure: 19, Beat: 1: Sixteenth: 4
    { 292 , 0 , 2 , 0 }, // Measure: 19, Beat: 2: Sixteenth: 1
    { 292 , 1 , 1 , 90 },
    { 292 , 2 , 1 , 62 },
    { 292 , 2 , 2 , 115 },
    { 293 , 1 , 1 , 78 }, // Measure: 19, Beat: 2: Sixteenth: 2
    { 294 , 2 , 2 , 78 }, // Measure: 19, Beat: 2: Sixteenth: 3
                                                        // Measure: 19, Beat: 2: Sixteenth: 4
    { 296 , 0 , 1 , 50 }, // Measure: 19, Beat: 3: Sixteenth: 1
    { 296 , 0 , 2 , 115 },
    { 296 , 2 , 1 , 67 },
    { 296 , 2 , 2 , 115 },
    { 297 , 0 , 2 , 0 }, // Measure: 19, Beat: 3: Sixteenth: 2
    { 298 , 2 , 2 , 78 }, // Measure: 19, Beat: 3: Sixteenth: 3
                                                        // Measure: 19, Beat: 3: Sixteenth: 4
    { 300 , 0 , 1 , 38 }, // Measure: 19, Beat: 4: Sixteenth: 1
    { 300 , 0 , 2 , 115 },
    { 300 , 1 , 1 , 88 },
    { 300 , 2 , 1 , 62 },
    { 300 , 2 , 2 , 115 },
    { 301 , 1 , 1 , 76 }, // Measure: 19, Beat: 4: Sixteenth: 2
    { 302 , 0 , 2 , 0 }, // Measure: 19, Beat: 4: Sixteenth: 3
    { 302 , 2 , 2 , 78 },
                                                        // Measure: 19, Beat: 4: Sixteenth: 4
    { 304 , 0 , 2 , 115 }, // Measure: 20, Beat: 1: Sixteenth: 1
    { 304 , 2 , 1 , 67 },
    { 304 , 2 , 2 , 115 },
                                                        // Measure: 20, Beat: 1: Sixteenth: 2
    { 306 , 2 , 2 , 78 }, // Measure: 20, Beat: 1: Sixteenth: 3
    { 307 , 0 , 2 , 0 }, // Measure: 20, Beat: 1: Sixteenth: 4
    { 308 , 0 , 2 , 115 }, // Measure: 20, Beat: 2: Sixteenth: 1
    { 308 , 1 , 1 , 86 },
    { 308 , 2 , 2 , 115 },
    { 309 , 1 , 1 , 74 }, // Measure: 20, Beat: 2: Sixteenth: 2
    { 310 , 0 , 2 , 0 }, // Measure: 20, Beat: 2: Sixteenth: 3
    { 310 , 2 , 2 , 78 },
                                                        // Measure: 20, Beat: 2: Sixteenth: 4
    { 312 , 0 , 1 , 50 }, // Measure: 20, Beat: 3: Sixteenth: 1
    { 312 , 0 , 2 , 115 },
    { 312 , 2 , 1 , 62 },
    { 312 , 2 , 2 , 115 },
    { 313 , 0 , 2 , 0 }, // Measure: 20, Beat: 3: Sixteenth: 2
    { 314 , 2 , 2 , 78 }, // Measure: 20, Beat: 3: Sixteenth: 3
                                                        // Measure: 20, Beat: 3: Sixteenth: 4
    { 316 , 0 , 1 , 38 }, // Measure: 20, Beat: 4: Sixteenth: 1
    { 316 , 0 , 2 , 115 },
    { 316 , 2 , 1 , 67 },
    { 316 , 2 , 2 , 115 },
                                                        // Measure: 20, Beat: 4: Sixteenth: 2
    { 318 , 0 , 2 , 0 }, // Measure: 20, Beat: 4: Sixteenth: 3
    { 318 , 2 , 2 , 78 },
                                                        // Measure: 20, Beat: 4: Sixteenth: 4
    { 320 , 1 , 2 , 0 }, // Measure: 21, Beat: 1: Sixteenth: 1
    { 320 , 2 , 2 , 0 },
    { 0, 0, 4, 0 }
};
DacNoteEvent Monty_On_The_Run[] = {
    { 0 , 1 , 3 , 12 },
    { 0 , 2 , 3 , 25 },
    { 0 , 0 , 1 , 43 }, // Measure: 1, Beat: 1: Sixteenth: 1
    { 0 , 0 , 2 , 100 },
    { 0 , 1 , 1 , 58 },
    { 0 , 1 , 2 , 100 },
    { 0 , 2 , 1 , 55 },
    { 0 , 2 , 2 , 100 },
                                                        // Measure: 1, Beat: 1: Sixteenth: 2
                                                        // Measure: 1, Beat: 1: Sixteenth: 3
                                                        // Measure: 1, Beat: 1: Sixteenth: 4
                                                        // Measure: 1, Beat: 2: Sixteenth: 1
                                                        // Measure: 1, Beat: 2: Sixteenth: 2
                                                        // Measure: 1, Beat: 2: Sixteenth: 3
                                                        // Measure: 1, Beat: 2: Sixteenth: 4
                                                        // Measure: 1, Beat: 3: Sixteenth: 1
                                                        // Measure: 1, Beat: 3: Sixteenth: 2
                                                        // Measure: 1, Beat: 3: Sixteenth: 3
    { 11 , 1 , 2 , 0 }, // Measure: 1, Beat: 3: Sixteenth: 4
    { 11 , 2 , 2 , 0 },
    { 12 , 1 , 2 , 100 }, // Measure: 1, Beat: 4: Sixteenth: 1
    { 12 , 2 , 2 , 100 },
    { 13 , 1 , 2 , 0 }, // Measure: 1, Beat: 4: Sixteenth: 2
    { 13 , 2 , 2 , 0 },
    { 14 , 1 , 1 , 62 }, // Measure: 1, Beat: 4: Sixteenth: 3
    { 14 , 1 , 2 , 100 },
    { 14 , 2 , 1 , 58 },
    { 14 , 2 , 2 , 100 },
                                                        // Measure: 1, Beat: 4: Sixteenth: 4
                                                        // Measure: 2, Beat: 1: Sixteenth: 1
                                                        // Measure: 2, Beat: 1: Sixteenth: 2
                                                        // Measure: 2, Beat: 1: Sixteenth: 3
                                                        // Measure: 2, Beat: 1: Sixteenth: 4
                                                        // Measure: 2, Beat: 2: Sixteenth: 1
                                                        // Measure: 2, Beat: 2: Sixteenth: 2
                                                        // Measure: 2, Beat: 2: Sixteenth: 3
                                                        // Measure: 2, Beat: 2: Sixteenth: 4
                                                        // Measure: 2, Beat: 3: Sixteenth: 1
                                                        // Measure: 2, Beat: 3: Sixteenth: 2
                                                        // Measure: 2, Beat: 3: Sixteenth: 3
    { 27 , 1 , 2 , 0 }, // Measure: 2, Beat: 3: Sixteenth: 4
    { 27 , 2 , 2 , 0 },
    { 28 , 1 , 2 , 100 }, // Measure: 2, Beat: 4: Sixteenth: 1
    { 28 , 2 , 2 , 100 },
    { 29 , 1 , 2 , 0 }, // Measure: 2, Beat: 4: Sixteenth: 2
    { 29 , 2 , 2 , 0 },
    { 30 , 1 , 1 , 61 }, // Measure: 2, Beat: 4: Sixteenth: 3
    { 30 , 1 , 2 , 100 },
    { 30 , 2 , 1 , 57 },
    { 30 , 2 , 2 , 100 },
                                                        // Measure: 2, Beat: 4: Sixteenth: 4
                                                        // Measure: 3, Beat: 1: Sixteenth: 1
                                                        // Measure: 3, Beat: 1: Sixteenth: 2
                                                        // Measure: 3, Beat: 1: Sixteenth: 3
                                                        // Measure: 3, Beat: 1: Sixteenth: 4
                                                        // Measure: 3, Beat: 2: Sixteenth: 1
                                                        // Measure: 3, Beat: 2: Sixteenth: 2
                                                        // Measure: 3, Beat: 2: Sixteenth: 3
                                                        // Measure: 3, Beat: 2: Sixteenth: 4
                                                        // Measure: 3, Beat: 3: Sixteenth: 1
                                                        // Measure: 3, Beat: 3: Sixteenth: 2
                                                        // Measure: 3, Beat: 3: Sixteenth: 3
    { 43 , 1 , 2 , 0 }, // Measure: 3, Beat: 3: Sixteenth: 4
    { 43 , 2 , 2 , 0 },
    { 44 , 1 , 2 , 100 }, // Measure: 3, Beat: 4: Sixteenth: 1
    { 44 , 2 , 2 , 100 },
    { 45 , 1 , 2 , 0 }, // Measure: 3, Beat: 4: Sixteenth: 2
    { 45 , 2 , 2 , 0 },
    { 46 , 1 , 1 , 64 }, // Measure: 3, Beat: 4: Sixteenth: 3
    { 46 , 1 , 2 , 100 },
    { 46 , 2 , 1 , 61 },
    { 46 , 2 , 2 , 100 },
                                                        // Measure: 3, Beat: 4: Sixteenth: 4
                                                        // Measure: 4, Beat: 1: Sixteenth: 1
                                                        // Measure: 4, Beat: 1: Sixteenth: 2
                                                        // Measure: 4, Beat: 1: Sixteenth: 3
                                                        // Measure: 4, Beat: 1: Sixteenth: 4
                                                        // Measure: 4, Beat: 2: Sixteenth: 1
                                                        // Measure: 4, Beat: 2: Sixteenth: 2
                                                        // Measure: 4, Beat: 2: Sixteenth: 3
                                                        // Measure: 4, Beat: 2: Sixteenth: 4
                                                        // Measure: 4, Beat: 3: Sixteenth: 1
                                                        // Measure: 4, Beat: 3: Sixteenth: 2
                                                        // Measure: 4, Beat: 3: Sixteenth: 3
                                                        // Measure: 4, Beat: 3: Sixteenth: 4
    { 60 , 0 , 2 , 0 }, // Measure: 4, Beat: 4: Sixteenth: 1
    { 60 , 1 , 2 , 0 },
    { 60 , 2 , 2 , 0 },
                                                        // Measure: 4, Beat: 4: Sixteenth: 2
                                                        // Measure: 4, Beat: 4: Sixteenth: 3
                                                        // Measure: 4, Beat: 4: Sixteenth: 4
    { 64 , 0 , 2 , 100 }, // Measure: 5, Beat: 1: Sixteenth: 1
    { 64 , 1 , 1 , 62 },
    { 64 , 1 , 2 , 100 },
    { 64 , 2 , 1 , 58 },
    { 64 , 2 , 2 , 100 },
                                                        // Measure: 5, Beat: 1: Sixteenth: 2
                                                        // Measure: 5, Beat: 1: Sixteenth: 3
                                                        // Measure: 5, Beat: 1: Sixteenth: 4
                                                        // Measure: 5, Beat: 2: Sixteenth: 1
                                                        // Measure: 5, Beat: 2: Sixteenth: 2
                                                        // Measure: 5, Beat: 2: Sixteenth: 3
                                                        // Measure: 5, Beat: 2: Sixteenth: 4
                                                        // Measure: 5, Beat: 3: Sixteenth: 1
                                                        // Measure: 5, Beat: 3: Sixteenth: 2
                                                        // Measure: 5, Beat: 3: Sixteenth: 3
    { 75 , 1 , 2 , 0 }, // Measure: 5, Beat: 3: Sixteenth: 4
    { 75 , 2 , 2 , 0 },
    { 76 , 1 , 2 , 100 }, // Measure: 5, Beat: 4: Sixteenth: 1
    { 76 , 2 , 2 , 100 },
    { 77 , 1 , 2 , 0 }, // Measure: 5, Beat: 4: Sixteenth: 2
    { 77 , 2 , 2 , 0 },
    { 78 , 1 , 1 , 65 }, // Measure: 5, Beat: 4: Sixteenth: 3
    { 78 , 1 , 2 , 100 },
    { 78 , 2 , 1 , 62 },
    { 78 , 2 , 2 , 100 },
                                                        // Measure: 5, Beat: 4: Sixteenth: 4
                                                        // Measure: 6, Beat: 1: Sixteenth: 1
                                                        // Measure: 6, Beat: 1: Sixteenth: 2
                                                        // Measure: 6, Beat: 1: Sixteenth: 3
                                                        // Measure: 6, Beat: 1: Sixteenth: 4
                                                        // Measure: 6, Beat: 2: Sixteenth: 1
                                                        // Measure: 6, Beat: 2: Sixteenth: 2
                                                        // Measure: 6, Beat: 2: Sixteenth: 3
                                                        // Measure: 6, Beat: 2: Sixteenth: 4
                                                        // Measure: 6, Beat: 3: Sixteenth: 1
                                                        // Measure: 6, Beat: 3: Sixteenth: 2
                                                        // Measure: 6, Beat: 3: Sixteenth: 3
    { 91 , 1 , 2 , 0 }, // Measure: 6, Beat: 3: Sixteenth: 4
    { 91 , 2 , 2 , 0 },
    { 92 , 1 , 2 , 100 }, // Measure: 6, Beat: 4: Sixteenth: 1
    { 92 , 2 , 2 , 100 },
    { 93 , 1 , 2 , 0 }, // Measure: 6, Beat: 4: Sixteenth: 2
    { 93 , 2 , 2 , 0 },
    { 94 , 1 , 1 , 64 }, // Measure: 6, Beat: 4: Sixteenth: 3
    { 94 , 1 , 2 , 100 },
    { 94 , 2 , 1 , 61 },
    { 94 , 2 , 2 , 100 },
                                                        // Measure: 6, Beat: 4: Sixteenth: 4
                                                        // Measure: 7, Beat: 1: Sixteenth: 1
                                                        // Measure: 7, Beat: 1: Sixteenth: 2
                                                        // Measure: 7, Beat: 1: Sixteenth: 3
                                                        // Measure: 7, Beat: 1: Sixteenth: 4
                                                        // Measure: 7, Beat: 2: Sixteenth: 1
                                                        // Measure: 7, Beat: 2: Sixteenth: 2
                                                        // Measure: 7, Beat: 2: Sixteenth: 3
                                                        // Measure: 7, Beat: 2: Sixteenth: 4
                                                        // Measure: 7, Beat: 3: Sixteenth: 1
                                                        // Measure: 7, Beat: 3: Sixteenth: 2
                                                        // Measure: 7, Beat: 3: Sixteenth: 3
    { 107 , 1 , 2 , 0 }, // Measure: 7, Beat: 3: Sixteenth: 4
    { 107 , 2 , 2 , 0 },
    { 108 , 1 , 2 , 100 }, // Measure: 7, Beat: 4: Sixteenth: 1
    { 108 , 2 , 2 , 100 },
    { 109 , 1 , 2 , 0 }, // Measure: 7, Beat: 4: Sixteenth: 2
    { 109 , 2 , 2 , 0 },
    { 110 , 1 , 1 , 67 }, // Measure: 7, Beat: 4: Sixteenth: 3
    { 110 , 1 , 2 , 100 },
    { 110 , 2 , 1 , 64 },
    { 110 , 2 , 2 , 100 },
                                                        // Measure: 7, Beat: 4: Sixteenth: 4
                                                        // Measure: 8, Beat: 1: Sixteenth: 1
                                                        // Measure: 8, Beat: 1: Sixteenth: 2
                                                        // Measure: 8, Beat: 1: Sixteenth: 3
                                                        // Measure: 8, Beat: 1: Sixteenth: 4
                                                        // Measure: 8, Beat: 2: Sixteenth: 1
                                                        // Measure: 8, Beat: 2: Sixteenth: 2
                                                        // Measure: 8, Beat: 2: Sixteenth: 3
                                                        // Measure: 8, Beat: 2: Sixteenth: 4
                                                        // Measure: 8, Beat: 3: Sixteenth: 1
                                                        // Measure: 8, Beat: 3: Sixteenth: 2
                                                        // Measure: 8, Beat: 3: Sixteenth: 3
                                                        // Measure: 8, Beat: 3: Sixteenth: 4
    { 124 , 0 , 2 , 0 }, // Measure: 8, Beat: 4: Sixteenth: 1
    { 124 , 1 , 2 , 0 },
    { 124 , 2 , 2 , 0 },
                                                        // Measure: 8, Beat: 4: Sixteenth: 2
                                                        // Measure: 8, Beat: 4: Sixteenth: 3
                                                        // Measure: 8, Beat: 4: Sixteenth: 4
    { 128 , 0 , 1 , 36 }, // Measure: 9, Beat: 1: Sixteenth: 1
    { 128 , 0 , 2 , 100 },
    { 128 , 1 , 1 , 63 },
    { 128 , 1 , 2 , 100 },
    { 128 , 2 , 1 , 60 },
    { 128 , 2 , 2 , 100 },
                                                        // Measure: 9, Beat: 1: Sixteenth: 2
                                                        // Measure: 9, Beat: 1: Sixteenth: 3
                                                        // Measure: 9, Beat: 1: Sixteenth: 4
                                                        // Measure: 9, Beat: 2: Sixteenth: 1
                                                        // Measure: 9, Beat: 2: Sixteenth: 2
                                                        // Measure: 9, Beat: 2: Sixteenth: 3
                                                        // Measure: 9, Beat: 2: Sixteenth: 4
                                                        // Measure: 9, Beat: 3: Sixteenth: 1
                                                        // Measure: 9, Beat: 3: Sixteenth: 2
                                                        // Measure: 9, Beat: 3: Sixteenth: 3
    { 139 , 1 , 2 , 0 }, // Measure: 9, Beat: 3: Sixteenth: 4
    { 139 , 2 , 2 , 0 },
    { 140 , 1 , 2 , 100 }, // Measure: 9, Beat: 4: Sixteenth: 1
    { 140 , 2 , 2 , 100 },
    { 141 , 1 , 2 , 0 }, // Measure: 9, Beat: 4: Sixteenth: 2
    { 141 , 2 , 2 , 0 },
    { 142 , 1 , 1 , 67 }, // Measure: 9, Beat: 4: Sixteenth: 3
    { 142 , 1 , 2 , 100 },
    { 142 , 2 , 1 , 63 },
    { 142 , 2 , 2 , 100 },
                                                        // Measure: 9, Beat: 4: Sixteenth: 4
                                                        // Measure: 10, Beat: 1: Sixteenth: 1
                                                        // Measure: 10, Beat: 1: Sixteenth: 2
                                                        // Measure: 10, Beat: 1: Sixteenth: 3
                                                        // Measure: 10, Beat: 1: Sixteenth: 4
                                                        // Measure: 10, Beat: 2: Sixteenth: 1
                                                        // Measure: 10, Beat: 2: Sixteenth: 2
                                                        // Measure: 10, Beat: 2: Sixteenth: 3
                                                        // Measure: 10, Beat: 2: Sixteenth: 4
                                                        // Measure: 10, Beat: 3: Sixteenth: 1
                                                        // Measure: 10, Beat: 3: Sixteenth: 2
                                                        // Measure: 10, Beat: 3: Sixteenth: 3
    { 155 , 1 , 2 , 0 }, // Measure: 10, Beat: 3: Sixteenth: 4
    { 155 , 2 , 2 , 0 },
    { 156 , 1 , 2 , 100 }, // Measure: 10, Beat: 4: Sixteenth: 1
    { 156 , 2 , 2 , 100 },
    { 157 , 1 , 2 , 0 }, // Measure: 10, Beat: 4: Sixteenth: 2
    { 157 , 2 , 2 , 0 },
    { 158 , 1 , 1 , 66 }, // Measure: 10, Beat: 4: Sixteenth: 3
    { 158 , 1 , 2 , 100 },
    { 158 , 2 , 1 , 62 },
    { 158 , 2 , 2 , 100 },
                                                        // Measure: 10, Beat: 4: Sixteenth: 4
                                                        // Measure: 11, Beat: 1: Sixteenth: 1
                                                        // Measure: 11, Beat: 1: Sixteenth: 2
                                                        // Measure: 11, Beat: 1: Sixteenth: 3
                                                        // Measure: 11, Beat: 1: Sixteenth: 4
                                                        // Measure: 11, Beat: 2: Sixteenth: 1
                                                        // Measure: 11, Beat: 2: Sixteenth: 2
                                                        // Measure: 11, Beat: 2: Sixteenth: 3
                                                        // Measure: 11, Beat: 2: Sixteenth: 4
                                                        // Measure: 11, Beat: 3: Sixteenth: 1
                                                        // Measure: 11, Beat: 3: Sixteenth: 2
                                                        // Measure: 11, Beat: 3: Sixteenth: 3
    { 171 , 1 , 2 , 0 }, // Measure: 11, Beat: 3: Sixteenth: 4
    { 171 , 2 , 2 , 0 },
    { 172 , 1 , 2 , 100 }, // Measure: 11, Beat: 4: Sixteenth: 1
    { 172 , 2 , 2 , 100 },
    { 173 , 1 , 2 , 0 }, // Measure: 11, Beat: 4: Sixteenth: 2
    { 173 , 2 , 2 , 0 },
    { 174 , 1 , 1 , 69 }, // Measure: 11, Beat: 4: Sixteenth: 3
    { 174 , 1 , 2 , 100 },
    { 174 , 2 , 1 , 66 },
    { 174 , 2 , 2 , 100 },
                                                        // Measure: 11, Beat: 4: Sixteenth: 4
                                                        // Measure: 12, Beat: 1: Sixteenth: 1
                                                        // Measure: 12, Beat: 1: Sixteenth: 2
                                                        // Measure: 12, Beat: 1: Sixteenth: 3
                                                        // Measure: 12, Beat: 1: Sixteenth: 4
                                                        // Measure: 12, Beat: 2: Sixteenth: 1
                                                        // Measure: 12, Beat: 2: Sixteenth: 2
                                                        // Measure: 12, Beat: 2: Sixteenth: 3
                                                        // Measure: 12, Beat: 2: Sixteenth: 4
                                                        // Measure: 12, Beat: 3: Sixteenth: 1
                                                        // Measure: 12, Beat: 3: Sixteenth: 2
                                                        // Measure: 12, Beat: 3: Sixteenth: 3
                                                        // Measure: 12, Beat: 3: Sixteenth: 4
    { 188 , 0 , 2 , 0 }, // Measure: 12, Beat: 4: Sixteenth: 1
    { 188 , 1 , 2 , 0 },
    { 188 , 2 , 2 , 0 },
                                                        // Measure: 12, Beat: 4: Sixteenth: 2
                                                        // Measure: 12, Beat: 4: Sixteenth: 3
                                                        // Measure: 12, Beat: 4: Sixteenth: 4
    { 192 , 0 , 2 , 100 }, // Measure: 13, Beat: 1: Sixteenth: 1
    { 192 , 1 , 1 , 67 },
    { 192 , 1 , 2 , 100 },
    { 192 , 2 , 1 , 63 },
    { 192 , 2 , 2 , 100 },
                                                        // Measure: 13, Beat: 1: Sixteenth: 2
                                                        // Measure: 13, Beat: 1: Sixteenth: 3
                                                        // Measure: 13, Beat: 1: Sixteenth: 4
                                                        // Measure: 13, Beat: 2: Sixteenth: 1
                                                        // Measure: 13, Beat: 2: Sixteenth: 2
                                                        // Measure: 13, Beat: 2: Sixteenth: 3
                                                        // Measure: 13, Beat: 2: Sixteenth: 4
                                                        // Measure: 13, Beat: 3: Sixteenth: 1
                                                        // Measure: 13, Beat: 3: Sixteenth: 2
                                                        // Measure: 13, Beat: 3: Sixteenth: 3
    { 203 , 1 , 2 , 0 }, // Measure: 13, Beat: 3: Sixteenth: 4
    { 203 , 2 , 2 , 0 },
    { 204 , 1 , 2 , 100 }, // Measure: 13, Beat: 4: Sixteenth: 1
    { 204 , 2 , 2 , 100 },
    { 205 , 1 , 2 , 0 }, // Measure: 13, Beat: 4: Sixteenth: 2
    { 205 , 2 , 2 , 0 },
    { 206 , 1 , 1 , 70 }, // Measure: 13, Beat: 4: Sixteenth: 3
    { 206 , 1 , 2 , 100 },
    { 206 , 2 , 1 , 67 },
    { 206 , 2 , 2 , 100 },
                                                        // Measure: 13, Beat: 4: Sixteenth: 4
                                                        // Measure: 14, Beat: 1: Sixteenth: 1
                                                        // Measure: 14, Beat: 1: Sixteenth: 2
                                                        // Measure: 14, Beat: 1: Sixteenth: 3
                                                        // Measure: 14, Beat: 1: Sixteenth: 4
                                                        // Measure: 14, Beat: 2: Sixteenth: 1
                                                        // Measure: 14, Beat: 2: Sixteenth: 2
                                                        // Measure: 14, Beat: 2: Sixteenth: 3
                                                        // Measure: 14, Beat: 2: Sixteenth: 4
                                                        // Measure: 14, Beat: 3: Sixteenth: 1
                                                        // Measure: 14, Beat: 3: Sixteenth: 2
                                                        // Measure: 14, Beat: 3: Sixteenth: 3
    { 219 , 1 , 2 , 0 }, // Measure: 14, Beat: 3: Sixteenth: 4
    { 219 , 2 , 2 , 0 },
    { 220 , 1 , 2 , 100 }, // Measure: 14, Beat: 4: Sixteenth: 1
    { 220 , 2 , 2 , 100 },
    { 221 , 1 , 2 , 0 }, // Measure: 14, Beat: 4: Sixteenth: 2
    { 221 , 2 , 2 , 0 },
    { 222 , 1 , 1 , 69 }, // Measure: 14, Beat: 4: Sixteenth: 3
    { 222 , 1 , 2 , 100 },
    { 222 , 2 , 1 , 66 },
    { 222 , 2 , 2 , 100 },
                                                        // Measure: 14, Beat: 4: Sixteenth: 4
                                                        // Measure: 15, Beat: 1: Sixteenth: 1
                                                        // Measure: 15, Beat: 1: Sixteenth: 2
                                                        // Measure: 15, Beat: 1: Sixteenth: 3
                                                        // Measure: 15, Beat: 1: Sixteenth: 4
                                                        // Measure: 15, Beat: 2: Sixteenth: 1
                                                        // Measure: 15, Beat: 2: Sixteenth: 2
                                                        // Measure: 15, Beat: 2: Sixteenth: 3
                                                        // Measure: 15, Beat: 2: Sixteenth: 4
                                                        // Measure: 15, Beat: 3: Sixteenth: 1
                                                        // Measure: 15, Beat: 3: Sixteenth: 2
                                                        // Measure: 15, Beat: 3: Sixteenth: 3
    { 235 , 1 , 2 , 0 }, // Measure: 15, Beat: 3: Sixteenth: 4
    { 235 , 2 , 2 , 0 },
    { 236 , 1 , 2 , 100 }, // Measure: 15, Beat: 4: Sixteenth: 1
    { 236 , 2 , 2 , 100 },
    { 237 , 1 , 2 , 0 }, // Measure: 15, Beat: 4: Sixteenth: 2
    { 237 , 2 , 2 , 0 },
    { 238 , 1 , 1 , 72 }, // Measure: 15, Beat: 4: Sixteenth: 3
    { 238 , 1 , 2 , 100 },
    { 238 , 2 , 1 , 69 },
    { 238 , 2 , 2 , 100 },
                                                        // Measure: 15, Beat: 4: Sixteenth: 4
                                                        // Measure: 16, Beat: 1: Sixteenth: 1
                                                        // Measure: 16, Beat: 1: Sixteenth: 2
                                                        // Measure: 16, Beat: 1: Sixteenth: 3
                                                        // Measure: 16, Beat: 1: Sixteenth: 4
                                                        // Measure: 16, Beat: 2: Sixteenth: 1
                                                        // Measure: 16, Beat: 2: Sixteenth: 2
                                                        // Measure: 16, Beat: 2: Sixteenth: 3
                                                        // Measure: 16, Beat: 2: Sixteenth: 4
                                                        // Measure: 16, Beat: 3: Sixteenth: 1
    { 249 , 2 , 1 , 67 }, // Measure: 16, Beat: 3: Sixteenth: 2
    { 250 , 1 , 1 , 73 }, // Measure: 16, Beat: 3: Sixteenth: 3
    { 250 , 2 , 1 , 65 },
    { 251 , 1 , 1 , 74 }, // Measure: 16, Beat: 3: Sixteenth: 4
    { 251 , 2 , 1 , 63 },
    { 252 , 0 , 2 , 0 }, // Measure: 16, Beat: 4: Sixteenth: 1
    { 252 , 1 , 1 , 75 },
    { 252 , 2 , 1 , 62 },
    { 253 , 1 , 1 , 76 }, // Measure: 16, Beat: 4: Sixteenth: 2
    { 253 , 2 , 1 , 60 },
    { 254 , 1 , 1 , 77 }, // Measure: 16, Beat: 4: Sixteenth: 3
    { 254 , 2 , 1 , 58 },
    { 255 , 1 , 1 , 78 }, // Measure: 16, Beat: 4: Sixteenth: 4
    { 255 , 2 , 1 , 57 },
    { 256 , 0 , 1 , 31 }, // Measure: 17, Beat: 1: Sixteenth: 1
    { 256 , 0 , 2 , 100 },
    { 256 , 1 , 1 , 79 },
    { 256 , 2 , 1 , 55 },
                                                        // Measure: 17, Beat: 1: Sixteenth: 2
                                                        // Measure: 17, Beat: 1: Sixteenth: 3
                                                        // Measure: 17, Beat: 1: Sixteenth: 4
    { 260 , 0 , 1 , 42 }, // Measure: 17, Beat: 2: Sixteenth: 1
    { 260 , 1 , 2 , 56 },
    { 260 , 2 , 2 , 56 },
                                                        // Measure: 17, Beat: 2: Sixteenth: 2
    { 262 , 0 , 1 , 43 }, // Measure: 17, Beat: 2: Sixteenth: 3
                                                        // Measure: 17, Beat: 2: Sixteenth: 4
    { 264 , 0 , 1 , 31 }, // Measure: 17, Beat: 3: Sixteenth: 1
    { 264 , 1 , 2 , 30 },
    { 264 , 2 , 2 , 30 },
                                                        // Measure: 17, Beat: 3: Sixteenth: 2
                                                        // Measure: 17, Beat: 3: Sixteenth: 3
                                                        // Measure: 17, Beat: 3: Sixteenth: 4
    { 268 , 0 , 1 , 42 }, // Measure: 17, Beat: 4: Sixteenth: 1
    { 268 , 1 , 2 , 0 },
    { 268 , 2 , 2 , 0 },
                                                        // Measure: 17, Beat: 4: Sixteenth: 2
    { 270 , 0 , 1 , 43 }, // Measure: 17, Beat: 4: Sixteenth: 3
                                                        // Measure: 17, Beat: 4: Sixteenth: 4
    { 272 , 0 , 1 , 31 }, // Measure: 18, Beat: 1: Sixteenth: 1
                                                        // Measure: 18, Beat: 1: Sixteenth: 2
                                                        // Measure: 18, Beat: 1: Sixteenth: 3
                                                        // Measure: 18, Beat: 1: Sixteenth: 4
    { 276 , 0 , 1 , 42 }, // Measure: 18, Beat: 2: Sixteenth: 1
                                                        // Measure: 18, Beat: 2: Sixteenth: 2
    { 278 , 0 , 1 , 43 }, // Measure: 18, Beat: 2: Sixteenth: 3
                                                        // Measure: 18, Beat: 2: Sixteenth: 4
    { 280 , 0 , 1 , 31 }, // Measure: 18, Beat: 3: Sixteenth: 1
                                                        // Measure: 18, Beat: 3: Sixteenth: 2
                                                        // Measure: 18, Beat: 3: Sixteenth: 3
                                                        // Measure: 18, Beat: 3: Sixteenth: 4
    { 284 , 0 , 1 , 42 }, // Measure: 18, Beat: 4: Sixteenth: 1
                                                        // Measure: 18, Beat: 4: Sixteenth: 2
    { 286 , 0 , 1 , 43 }, // Measure: 18, Beat: 4: Sixteenth: 3
                                                        // Measure: 18, Beat: 4: Sixteenth: 4
    { 288 , 0 , 1 , 31 }, // Measure: 19, Beat: 1: Sixteenth: 1
                                                        // Measure: 19, Beat: 1: Sixteenth: 2
                                                        // Measure: 19, Beat: 1: Sixteenth: 3
                                                        // Measure: 19, Beat: 1: Sixteenth: 4
    { 292 , 0 , 1 , 42 }, // Measure: 19, Beat: 2: Sixteenth: 1
                                                        // Measure: 19, Beat: 2: Sixteenth: 2
    { 294 , 0 , 1 , 43 }, // Measure: 19, Beat: 2: Sixteenth: 3
                                                        // Measure: 19, Beat: 2: Sixteenth: 4
    { 296 , 0 , 1 , 31 }, // Measure: 19, Beat: 3: Sixteenth: 1
                                                        // Measure: 19, Beat: 3: Sixteenth: 2
                                                        // Measure: 19, Beat: 3: Sixteenth: 3
                                                        // Measure: 19, Beat: 3: Sixteenth: 4
    { 300 , 0 , 1 , 42 }, // Measure: 19, Beat: 4: Sixteenth: 1
                                                        // Measure: 19, Beat: 4: Sixteenth: 2
    { 302 , 0 , 1 , 43 }, // Measure: 19, Beat: 4: Sixteenth: 3
                                                        // Measure: 19, Beat: 4: Sixteenth: 4
    { 304 , 0 , 1 , 31 }, // Measure: 20, Beat: 1: Sixteenth: 1
                                                        // Measure: 20, Beat: 1: Sixteenth: 2
    { 306 , 2 , 1 , 67 }, // Measure: 20, Beat: 1: Sixteenth: 3
    { 306 , 2 , 2 , 100 },
    { 307 , 2 , 1 , 79 }, // Measure: 20, Beat: 1: Sixteenth: 4
    { 308 , 0 , 1 , 42 }, // Measure: 20, Beat: 2: Sixteenth: 1
    { 308 , 2 , 1 , 67 },
    { 309 , 2 , 1 , 79 }, // Measure: 20, Beat: 2: Sixteenth: 2
    { 310 , 0 , 1 , 43 }, // Measure: 20, Beat: 2: Sixteenth: 3
    { 310 , 2 , 1 , 62 },
    { 311 , 2 , 1 , 74 }, // Measure: 20, Beat: 2: Sixteenth: 4
    { 312 , 0 , 1 , 31 }, // Measure: 20, Beat: 3: Sixteenth: 1
    { 312 , 2 , 1 , 62 },
    { 313 , 2 , 1 , 74 }, // Measure: 20, Beat: 3: Sixteenth: 2
    { 314 , 2 , 1 , 55 }, // Measure: 20, Beat: 3: Sixteenth: 3
    { 315 , 2 , 1 , 67 }, // Measure: 20, Beat: 3: Sixteenth: 4
    { 316 , 0 , 1 , 50 }, // Measure: 20, Beat: 4: Sixteenth: 1
    { 316 , 2 , 1 , 55 },
    { 317 , 0 , 1 , 46 }, // Measure: 20, Beat: 4: Sixteenth: 2
    { 317 , 2 , 1 , 67 },
    { 318 , 0 , 1 , 43 }, // Measure: 20, Beat: 4: Sixteenth: 3
    { 318 , 2 , 2 , 0 },
    { 319 , 0 , 1 , 38 }, // Measure: 20, Beat: 4: Sixteenth: 4
    { 320 , 0 , 1 , 31 }, // Measure: 21, Beat: 1: Sixteenth: 1
    { 320 , 1 , 1 , 67 },
    { 320 , 1 , 2 , 100 },
                                                        // Measure: 21, Beat: 1: Sixteenth: 2
    { 322 , 1 , 1 , 74 }, // Measure: 21, Beat: 1: Sixteenth: 3
    { 323 , 2 , 2 , 50 }, // Measure: 21, Beat: 1: Sixteenth: 4
    { 324 , 0 , 1 , 42 }, // Measure: 21, Beat: 2: Sixteenth: 1
    { 324 , 1 , 1 , 73 },
    { 325 , 2 , 1 , 74 }, // Measure: 21, Beat: 2: Sixteenth: 2
    { 326 , 0 , 1 , 43 }, // Measure: 21, Beat: 2: Sixteenth: 3
    { 326 , 1 , 1 , 74 },
    { 327 , 2 , 1 , 73 }, // Measure: 21, Beat: 2: Sixteenth: 4
    { 328 , 0 , 1 , 31 }, // Measure: 21, Beat: 3: Sixteenth: 1
    { 328 , 1 , 1 , 79 },
    { 329 , 2 , 1 , 74 }, // Measure: 21, Beat: 3: Sixteenth: 2
    { 330 , 1 , 1 , 74 }, // Measure: 21, Beat: 3: Sixteenth: 3
    { 331 , 2 , 1 , 79 }, // Measure: 21, Beat: 3: Sixteenth: 4
    { 332 , 0 , 1 , 42 }, // Measure: 21, Beat: 4: Sixteenth: 1
    { 332 , 1 , 1 , 73 },
    { 333 , 2 , 1 , 74 }, // Measure: 21, Beat: 4: Sixteenth: 2
    { 334 , 0 , 1 , 43 }, // Measure: 21, Beat: 4: Sixteenth: 3
    { 334 , 1 , 1 , 74 },
    { 335 , 2 , 1 , 73 }, // Measure: 21, Beat: 4: Sixteenth: 4
    { 336 , 0 , 1 , 31 }, // Measure: 22, Beat: 1: Sixteenth: 1
    { 336 , 1 , 1 , 67 },
    { 337 , 2 , 1 , 74 }, // Measure: 22, Beat: 1: Sixteenth: 2
    { 338 , 1 , 1 , 74 }, // Measure: 22, Beat: 1: Sixteenth: 3
    { 339 , 2 , 1 , 67 }, // Measure: 22, Beat: 1: Sixteenth: 4
    { 340 , 0 , 1 , 42 }, // Measure: 22, Beat: 2: Sixteenth: 1
    { 340 , 1 , 1 , 73 },
    { 341 , 2 , 1 , 74 }, // Measure: 22, Beat: 2: Sixteenth: 2
    { 342 , 0 , 1 , 43 }, // Measure: 22, Beat: 2: Sixteenth: 3
    { 342 , 1 , 1 , 74 },
    { 343 , 2 , 1 , 73 }, // Measure: 22, Beat: 2: Sixteenth: 4
    { 344 , 0 , 1 , 31 }, // Measure: 22, Beat: 3: Sixteenth: 1
    { 344 , 1 , 1 , 79 },
    { 345 , 2 , 1 , 74 }, // Measure: 22, Beat: 3: Sixteenth: 2
    { 346 , 1 , 1 , 78 }, // Measure: 22, Beat: 3: Sixteenth: 3
    { 347 , 2 , 1 , 79 }, // Measure: 22, Beat: 3: Sixteenth: 4
    { 348 , 0 , 1 , 42 }, // Measure: 22, Beat: 4: Sixteenth: 1
    { 348 , 1 , 1 , 79 },
    { 349 , 2 , 1 , 78 }, // Measure: 22, Beat: 4: Sixteenth: 2
    { 350 , 0 , 1 , 43 }, // Measure: 22, Beat: 4: Sixteenth: 3
    { 350 , 1 , 1 , 81 },
    { 351 , 2 , 1 , 79 }, // Measure: 22, Beat: 4: Sixteenth: 4
    { 352 , 0 , 1 , 33 }, // Measure: 23, Beat: 1: Sixteenth: 1
    { 352 , 1 , 1 , 82 },
    { 353 , 2 , 1 , 81 }, // Measure: 23, Beat: 1: Sixteenth: 2
    { 354 , 1 , 1 , 84 }, // Measure: 23, Beat: 1: Sixteenth: 3
    { 355 , 1 , 1 , 82 }, // Measure: 23, Beat: 1: Sixteenth: 4
    { 355 , 2 , 1 , 82 },
    { 356 , 0 , 1 , 44 }, // Measure: 23, Beat: 2: Sixteenth: 1
    { 356 , 1 , 1 , 81 },
    { 357 , 2 , 1 , 84 }, // Measure: 23, Beat: 2: Sixteenth: 2
    { 358 , 0 , 1 , 45 }, // Measure: 23, Beat: 2: Sixteenth: 3
    { 358 , 1 , 1 , 79 },
    { 358 , 2 , 1 , 82 },
    { 359 , 2 , 1 , 81 }, // Measure: 23, Beat: 2: Sixteenth: 4
    { 360 , 0 , 1 , 33 }, // Measure: 23, Beat: 3: Sixteenth: 1
    { 360 , 1 , 1 , 87 },
    { 361 , 2 , 1 , 79 }, // Measure: 23, Beat: 3: Sixteenth: 2
    { 362 , 1 , 1 , 89 }, // Measure: 23, Beat: 3: Sixteenth: 3
    { 363 , 1 , 1 , 87 }, // Measure: 23, Beat: 3: Sixteenth: 4
    { 363 , 2 , 1 , 87 },
    { 364 , 0 , 1 , 44 }, // Measure: 23, Beat: 4: Sixteenth: 1
    { 364 , 1 , 1 , 86 },
    { 365 , 2 , 1 , 89 }, // Measure: 23, Beat: 4: Sixteenth: 2
    { 366 , 0 , 1 , 45 }, // Measure: 23, Beat: 4: Sixteenth: 3
    { 366 , 1 , 1 , 84 },
    { 366 , 2 , 1 , 87 },
    { 367 , 2 , 1 , 86 }, // Measure: 23, Beat: 4: Sixteenth: 4
    { 368 , 0 , 1 , 38 }, // Measure: 24, Beat: 1: Sixteenth: 1
    { 368 , 1 , 1 , 86 },
    { 369 , 2 , 1 , 84 }, // Measure: 24, Beat: 1: Sixteenth: 2
                                                        // Measure: 24, Beat: 1: Sixteenth: 3
    { 371 , 2 , 1 , 86 }, // Measure: 24, Beat: 1: Sixteenth: 4
    { 372 , 0 , 1 , 40 }, // Measure: 24, Beat: 2: Sixteenth: 1
    { 372 , 1 , 2 , 85 },
                                                        // Measure: 24, Beat: 2: Sixteenth: 2
                                                        // Measure: 24, Beat: 2: Sixteenth: 3
    { 375 , 2 , 2 , 42 }, // Measure: 24, Beat: 2: Sixteenth: 4
    { 376 , 0 , 1 , 41 }, // Measure: 24, Beat: 3: Sixteenth: 1
    { 376 , 1 , 2 , 48 },
                                                        // Measure: 24, Beat: 3: Sixteenth: 2
                                                        // Measure: 24, Beat: 3: Sixteenth: 3
    { 379 , 2 , 2 , 24 }, // Measure: 24, Beat: 3: Sixteenth: 4
    { 380 , 0 , 1 , 42 }, // Measure: 24, Beat: 4: Sixteenth: 1
    { 380 , 1 , 2 , 0 },
                                                        // Measure: 24, Beat: 4: Sixteenth: 2
                                                        // Measure: 24, Beat: 4: Sixteenth: 3
    { 383 , 2 , 2 , 0 }, // Measure: 24, Beat: 4: Sixteenth: 4
    { 384 , 0 , 1 , 31 }, // Measure: 25, Beat: 1: Sixteenth: 1
    { 384 , 1 , 1 , 67 },
    { 384 , 1 , 2 , 100 },
                                                        // Measure: 25, Beat: 1: Sixteenth: 2
    { 386 , 1 , 1 , 74 }, // Measure: 25, Beat: 1: Sixteenth: 3
    { 387 , 2 , 1 , 67 }, // Measure: 25, Beat: 1: Sixteenth: 4
    { 387 , 2 , 2 , 50 },
    { 388 , 0 , 1 , 42 }, // Measure: 25, Beat: 2: Sixteenth: 1
    { 388 , 1 , 1 , 73 },
    { 389 , 2 , 1 , 74 }, // Measure: 25, Beat: 2: Sixteenth: 2
    { 390 , 0 , 1 , 43 }, // Measure: 25, Beat: 2: Sixteenth: 3
    { 390 , 1 , 1 , 74 },
    { 391 , 2 , 1 , 73 }, // Measure: 25, Beat: 2: Sixteenth: 4
    { 392 , 0 , 1 , 31 }, // Measure: 25, Beat: 3: Sixteenth: 1
    { 392 , 1 , 1 , 79 },
    { 393 , 2 , 1 , 74 }, // Measure: 25, Beat: 3: Sixteenth: 2
    { 394 , 1 , 1 , 74 }, // Measure: 25, Beat: 3: Sixteenth: 3
    { 395 , 2 , 1 , 79 }, // Measure: 25, Beat: 3: Sixteenth: 4
    { 396 , 0 , 1 , 42 }, // Measure: 25, Beat: 4: Sixteenth: 1
    { 396 , 1 , 1 , 73 },
    { 397 , 2 , 1 , 74 }, // Measure: 25, Beat: 4: Sixteenth: 2
    { 398 , 0 , 1 , 43 }, // Measure: 25, Beat: 4: Sixteenth: 3
    { 398 , 1 , 1 , 74 },
    { 399 , 2 , 1 , 73 }, // Measure: 25, Beat: 4: Sixteenth: 4
    { 400 , 0 , 1 , 31 }, // Measure: 26, Beat: 1: Sixteenth: 1
    { 400 , 1 , 1 , 67 },
    { 401 , 2 , 1 , 74 }, // Measure: 26, Beat: 1: Sixteenth: 2
    { 402 , 1 , 1 , 74 }, // Measure: 26, Beat: 1: Sixteenth: 3
    { 403 , 2 , 1 , 67 }, // Measure: 26, Beat: 1: Sixteenth: 4
    { 404 , 0 , 1 , 42 }, // Measure: 26, Beat: 2: Sixteenth: 1
    { 404 , 1 , 1 , 73 },
    { 405 , 2 , 1 , 74 }, // Measure: 26, Beat: 2: Sixteenth: 2
    { 406 , 0 , 1 , 43 }, // Measure: 26, Beat: 2: Sixteenth: 3
    { 406 , 1 , 1 , 74 },
    { 407 , 2 , 1 , 73 }, // Measure: 26, Beat: 2: Sixteenth: 4
    { 408 , 0 , 1 , 31 }, // Measure: 26, Beat: 3: Sixteenth: 1
    { 408 , 1 , 1 , 79 },
    { 409 , 2 , 1 , 74 }, // Measure: 26, Beat: 3: Sixteenth: 2
    { 410 , 1 , 1 , 78 }, // Measure: 26, Beat: 3: Sixteenth: 3
    { 411 , 2 , 1 , 79 }, // Measure: 26, Beat: 3: Sixteenth: 4
    { 412 , 0 , 1 , 42 }, // Measure: 26, Beat: 4: Sixteenth: 1
    { 412 , 1 , 1 , 79 },
    { 413 , 2 , 1 , 78 }, // Measure: 26, Beat: 4: Sixteenth: 2
    { 414 , 0 , 1 , 43 }, // Measure: 26, Beat: 4: Sixteenth: 3
    { 414 , 1 , 1 , 81 },
    { 415 , 2 , 1 , 79 }, // Measure: 26, Beat: 4: Sixteenth: 4
    { 416 , 0 , 1 , 33 }, // Measure: 27, Beat: 1: Sixteenth: 1
    { 416 , 1 , 1 , 82 },
    { 417 , 2 , 1 , 81 }, // Measure: 27, Beat: 1: Sixteenth: 2
    { 418 , 1 , 1 , 84 }, // Measure: 27, Beat: 1: Sixteenth: 3
    { 419 , 1 , 1 , 82 }, // Measure: 27, Beat: 1: Sixteenth: 4
    { 419 , 2 , 1 , 82 },
    { 420 , 0 , 1 , 44 }, // Measure: 27, Beat: 2: Sixteenth: 1
    { 420 , 1 , 1 , 81 },
    { 421 , 2 , 1 , 84 }, // Measure: 27, Beat: 2: Sixteenth: 2
    { 422 , 0 , 1 , 45 }, // Measure: 27, Beat: 2: Sixteenth: 3
    { 422 , 1 , 1 , 79 },
    { 422 , 2 , 1 , 82 },
    { 423 , 2 , 1 , 81 }, // Measure: 27, Beat: 2: Sixteenth: 4
    { 424 , 0 , 1 , 33 }, // Measure: 27, Beat: 3: Sixteenth: 1
    { 424 , 1 , 1 , 87 },
    { 425 , 2 , 1 , 79 }, // Measure: 27, Beat: 3: Sixteenth: 2
    { 426 , 1 , 1 , 89 }, // Measure: 27, Beat: 3: Sixteenth: 3
    { 427 , 1 , 1 , 87 }, // Measure: 27, Beat: 3: Sixteenth: 4
    { 427 , 2 , 1 , 87 },
    { 428 , 0 , 1 , 44 }, // Measure: 27, Beat: 4: Sixteenth: 1
    { 428 , 1 , 1 , 86 },
    { 429 , 2 , 1 , 89 }, // Measure: 27, Beat: 4: Sixteenth: 2
    { 430 , 0 , 1 , 45 }, // Measure: 27, Beat: 4: Sixteenth: 3
    { 430 , 1 , 1 , 84 },
    { 430 , 2 , 1 , 87 },
    { 431 , 2 , 1 , 86 }, // Measure: 27, Beat: 4: Sixteenth: 4
    { 432 , 0 , 1 , 38 }, // Measure: 28, Beat: 1: Sixteenth: 1
    { 432 , 1 , 1 , 82 },
    { 433 , 2 , 1 , 84 }, // Measure: 28, Beat: 1: Sixteenth: 2
    { 434 , 1 , 1 , 84 }, // Measure: 28, Beat: 1: Sixteenth: 3
    { 435 , 1 , 1 , 82 }, // Measure: 28, Beat: 1: Sixteenth: 4
    { 435 , 2 , 1 , 82 },
    { 436 , 0 , 1 , 49 }, // Measure: 28, Beat: 2: Sixteenth: 1
    { 436 , 1 , 1 , 81 },
    { 437 , 2 , 1 , 84 }, // Measure: 28, Beat: 2: Sixteenth: 2
    { 438 , 0 , 1 , 50 }, // Measure: 28, Beat: 2: Sixteenth: 3
    { 438 , 1 , 1 , 86 },
    { 438 , 2 , 1 , 82 },
    { 439 , 2 , 1 , 81 }, // Measure: 28, Beat: 2: Sixteenth: 4
    { 440 , 0 , 1 , 31 }, // Measure: 28, Beat: 3: Sixteenth: 1
    { 440 , 1 , 1 , 79 },
    { 441 , 2 , 1 , 86 }, // Measure: 28, Beat: 3: Sixteenth: 2
                                                        // Measure: 28, Beat: 3: Sixteenth: 3
    { 443 , 2 , 1 , 79 }, // Measure: 28, Beat: 3: Sixteenth: 4
    { 444 , 0 , 1 , 42 }, // Measure: 28, Beat: 4: Sixteenth: 1
    { 444 , 1 , 2 , 0 },
                                                        // Measure: 28, Beat: 4: Sixteenth: 2
    { 446 , 0 , 1 , 43 }, // Measure: 28, Beat: 4: Sixteenth: 3
    { 447 , 2 , 2 , 0 }, // Measure: 28, Beat: 4: Sixteenth: 4
    { 448 , 0 , 1 , 36 }, // Measure: 29, Beat: 1: Sixteenth: 1
    { 448 , 2 , 1 , 84 },
    { 448 , 2 , 2 , 100 },
                                                        // Measure: 29, Beat: 1: Sixteenth: 2
                                                        // Measure: 29, Beat: 1: Sixteenth: 3
                                                        // Measure: 29, Beat: 1: Sixteenth: 4
    { 452 , 0 , 1 , 48 }, // Measure: 29, Beat: 2: Sixteenth: 1
    { 452 , 1 , 1 , 67 },
    { 452 , 1 , 2 , 50 },
                                                        // Measure: 29, Beat: 2: Sixteenth: 2
                                                        // Measure: 29, Beat: 2: Sixteenth: 3
                                                        // Measure: 29, Beat: 2: Sixteenth: 4
    { 456 , 0 , 1 , 36 }, // Measure: 29, Beat: 3: Sixteenth: 1
    { 456 , 1 , 1 , 63 },
                                                        // Measure: 29, Beat: 3: Sixteenth: 2
                                                        // Measure: 29, Beat: 3: Sixteenth: 3
                                                        // Measure: 29, Beat: 3: Sixteenth: 4
    { 460 , 0 , 1 , 48 }, // Measure: 29, Beat: 4: Sixteenth: 1
    { 460 , 1 , 1 , 60 },
                                                        // Measure: 29, Beat: 4: Sixteenth: 2
                                                        // Measure: 29, Beat: 4: Sixteenth: 3
                                                        // Measure: 29, Beat: 4: Sixteenth: 4
    { 464 , 0 , 1 , 32 }, // Measure: 30, Beat: 1: Sixteenth: 1
    { 464 , 1 , 1 , 59 },
                                                        // Measure: 30, Beat: 1: Sixteenth: 2
                                                        // Measure: 30, Beat: 1: Sixteenth: 3
                                                        // Measure: 30, Beat: 1: Sixteenth: 4
    { 468 , 0 , 1 , 44 }, // Measure: 30, Beat: 2: Sixteenth: 1
    { 468 , 1 , 2 , 31 },
    { 468 , 2 , 1 , 87 },
    { 469 , 2 , 1 , 86 }, // Measure: 30, Beat: 2: Sixteenth: 2
    { 470 , 2 , 1 , 87 }, // Measure: 30, Beat: 2: Sixteenth: 3
    { 471 , 2 , 1 , 86 }, // Measure: 30, Beat: 2: Sixteenth: 4
    { 472 , 0 , 1 , 32 }, // Measure: 30, Beat: 3: Sixteenth: 1
    { 472 , 1 , 2 , 17 },
    { 472 , 2 , 1 , 87 },
                                                        // Measure: 30, Beat: 3: Sixteenth: 2
    { 474 , 2 , 1 , 89 }, // Measure: 30, Beat: 3: Sixteenth: 3
                                                        // Measure: 30, Beat: 3: Sixteenth: 4
    { 476 , 0 , 1 , 44 }, // Measure: 30, Beat: 4: Sixteenth: 1
    { 476 , 1 , 2 , 0 },
    { 476 , 2 , 1 , 87 },
                                                        // Measure: 30, Beat: 4: Sixteenth: 2
    { 478 , 2 , 1 , 86 }, // Measure: 30, Beat: 4: Sixteenth: 3
                                                        // Measure: 30, Beat: 4: Sixteenth: 4
    { 480 , 0 , 1 , 36 }, // Measure: 31, Beat: 1: Sixteenth: 1
    { 480 , 2 , 1 , 84 },
                                                        // Measure: 31, Beat: 1: Sixteenth: 2
                                                        // Measure: 31, Beat: 1: Sixteenth: 3
                                                        // Measure: 31, Beat: 1: Sixteenth: 4
    { 484 , 0 , 1 , 48 }, // Measure: 31, Beat: 2: Sixteenth: 1
    { 484 , 1 , 1 , 67 },
    { 484 , 1 , 2 , 50 },
                                                        // Measure: 31, Beat: 2: Sixteenth: 2
                                                        // Measure: 31, Beat: 2: Sixteenth: 3
                                                        // Measure: 31, Beat: 2: Sixteenth: 4
    { 488 , 0 , 1 , 36 }, // Measure: 31, Beat: 3: Sixteenth: 1
    { 488 , 1 , 1 , 63 },
                                                        // Measure: 31, Beat: 3: Sixteenth: 2
                                                        // Measure: 31, Beat: 3: Sixteenth: 3
                                                        // Measure: 31, Beat: 3: Sixteenth: 4
    { 492 , 0 , 1 , 48 }, // Measure: 31, Beat: 4: Sixteenth: 1
    { 492 , 1 , 1 , 60 },
                                                        // Measure: 31, Beat: 4: Sixteenth: 2
                                                        // Measure: 31, Beat: 4: Sixteenth: 3
                                                        // Measure: 31, Beat: 4: Sixteenth: 4
    { 496 , 0 , 1 , 32 }, // Measure: 32, Beat: 1: Sixteenth: 1
    { 496 , 1 , 1 , 59 },
                                                        // Measure: 32, Beat: 1: Sixteenth: 2
                                                        // Measure: 32, Beat: 1: Sixteenth: 3
                                                        // Measure: 32, Beat: 1: Sixteenth: 4
    { 500 , 0 , 1 , 44 }, // Measure: 32, Beat: 2: Sixteenth: 1
    { 500 , 1 , 2 , 31 },
    { 500 , 2 , 1 , 87 },
    { 501 , 2 , 1 , 86 }, // Measure: 32, Beat: 2: Sixteenth: 2
    { 502 , 2 , 1 , 87 }, // Measure: 32, Beat: 2: Sixteenth: 3
    { 503 , 2 , 1 , 86 }, // Measure: 32, Beat: 2: Sixteenth: 4
    { 504 , 0 , 1 , 32 }, // Measure: 32, Beat: 3: Sixteenth: 1
    { 504 , 1 , 2 , 17 },
    { 504 , 2 , 1 , 87 },
                                                        // Measure: 32, Beat: 3: Sixteenth: 2
    { 506 , 2 , 1 , 89 }, // Measure: 32, Beat: 3: Sixteenth: 3
                                                        // Measure: 32, Beat: 3: Sixteenth: 4
    { 508 , 0 , 1 , 44 }, // Measure: 32, Beat: 4: Sixteenth: 1
    { 508 , 1 , 2 , 0 },
    { 508 , 2 , 1 , 87 },
                                                        // Measure: 32, Beat: 4: Sixteenth: 2
    { 510 , 2 , 1 , 86 }, // Measure: 32, Beat: 4: Sixteenth: 3
                                                        // Measure: 32, Beat: 4: Sixteenth: 4
    { 512 , 0 , 1 , 37 }, // Measure: 33, Beat: 1: Sixteenth: 1
    { 512 , 2 , 1 , 88 },
                                                        // Measure: 33, Beat: 1: Sixteenth: 2
                                                        // Measure: 33, Beat: 1: Sixteenth: 3
                                                        // Measure: 33, Beat: 1: Sixteenth: 4
    { 516 , 0 , 1 , 49 }, // Measure: 33, Beat: 2: Sixteenth: 1
    { 516 , 1 , 1 , 68 },
    { 516 , 1 , 2 , 50 },
                                                        // Measure: 33, Beat: 2: Sixteenth: 2
                                                        // Measure: 33, Beat: 2: Sixteenth: 3
                                                        // Measure: 33, Beat: 2: Sixteenth: 4
    { 520 , 0 , 1 , 37 }, // Measure: 33, Beat: 3: Sixteenth: 1
    { 520 , 1 , 1 , 64 },
                                                        // Measure: 33, Beat: 3: Sixteenth: 2
                                                        // Measure: 33, Beat: 3: Sixteenth: 3
                                                        // Measure: 33, Beat: 3: Sixteenth: 4
    { 524 , 0 , 1 , 49 }, // Measure: 33, Beat: 4: Sixteenth: 1
    { 524 , 1 , 1 , 61 },
                                                        // Measure: 33, Beat: 4: Sixteenth: 2
                                                        // Measure: 33, Beat: 4: Sixteenth: 3
                                                        // Measure: 33, Beat: 4: Sixteenth: 4
    { 528 , 0 , 1 , 33 }, // Measure: 34, Beat: 1: Sixteenth: 1
    { 528 , 1 , 1 , 60 },
                                                        // Measure: 34, Beat: 1: Sixteenth: 2
                                                        // Measure: 34, Beat: 1: Sixteenth: 3
                                                        // Measure: 34, Beat: 1: Sixteenth: 4
    { 532 , 0 , 1 , 45 }, // Measure: 34, Beat: 2: Sixteenth: 1
    { 532 , 1 , 2 , 31 },
    { 532 , 2 , 1 , 91 },
    { 533 , 2 , 1 , 90 }, // Measure: 34, Beat: 2: Sixteenth: 2
    { 534 , 2 , 1 , 91 }, // Measure: 34, Beat: 2: Sixteenth: 3
    { 535 , 2 , 1 , 90 }, // Measure: 34, Beat: 2: Sixteenth: 4
    { 536 , 0 , 1 , 33 }, // Measure: 34, Beat: 3: Sixteenth: 1
    { 536 , 1 , 2 , 17 },
    { 536 , 2 , 1 , 91 },
                                                        // Measure: 34, Beat: 3: Sixteenth: 2
    { 538 , 2 , 1 , 93 }, // Measure: 34, Beat: 3: Sixteenth: 3
                                                        // Measure: 34, Beat: 3: Sixteenth: 4
    { 540 , 0 , 1 , 45 }, // Measure: 34, Beat: 4: Sixteenth: 1
    { 540 , 1 , 2 , 0 },
    { 540 , 2 , 1 , 91 },
                                                        // Measure: 34, Beat: 4: Sixteenth: 2
    { 542 , 2 , 1 , 90 }, // Measure: 34, Beat: 4: Sixteenth: 3
                                                        // Measure: 34, Beat: 4: Sixteenth: 4
    { 544 , 0 , 1 , 37 }, // Measure: 35, Beat: 1: Sixteenth: 1
    { 544 , 2 , 1 , 88 },
                                                        // Measure: 35, Beat: 1: Sixteenth: 2
                                                        // Measure: 35, Beat: 1: Sixteenth: 3
                                                        // Measure: 35, Beat: 1: Sixteenth: 4
    { 548 , 0 , 1 , 49 }, // Measure: 35, Beat: 2: Sixteenth: 1
    { 548 , 1 , 1 , 68 },
    { 548 , 1 , 2 , 50 },
                                                        // Measure: 35, Beat: 2: Sixteenth: 2
                                                        // Measure: 35, Beat: 2: Sixteenth: 3
                                                        // Measure: 35, Beat: 2: Sixteenth: 4
    { 552 , 0 , 1 , 37 }, // Measure: 35, Beat: 3: Sixteenth: 1
    { 552 , 1 , 1 , 64 },
                                                        // Measure: 35, Beat: 3: Sixteenth: 2
                                                        // Measure: 35, Beat: 3: Sixteenth: 3
                                                        // Measure: 35, Beat: 3: Sixteenth: 4
    { 556 , 0 , 1 , 49 }, // Measure: 35, Beat: 4: Sixteenth: 1
    { 556 , 1 , 1 , 61 },
                                                        // Measure: 35, Beat: 4: Sixteenth: 2
                                                        // Measure: 35, Beat: 4: Sixteenth: 3
                                                        // Measure: 35, Beat: 4: Sixteenth: 4
    { 560 , 0 , 1 , 33 }, // Measure: 36, Beat: 1: Sixteenth: 1
    { 560 , 1 , 1 , 60 },
                                                        // Measure: 36, Beat: 1: Sixteenth: 2
                                                        // Measure: 36, Beat: 1: Sixteenth: 3
                                                        // Measure: 36, Beat: 1: Sixteenth: 4
    { 564 , 0 , 1 , 45 }, // Measure: 36, Beat: 2: Sixteenth: 1
    { 564 , 1 , 2 , 31 },
    { 564 , 2 , 1 , 91 },
    { 565 , 2 , 1 , 90 }, // Measure: 36, Beat: 2: Sixteenth: 2
    { 566 , 2 , 1 , 91 }, // Measure: 36, Beat: 2: Sixteenth: 3
    { 567 , 2 , 1 , 90 }, // Measure: 36, Beat: 2: Sixteenth: 4
    { 568 , 0 , 1 , 33 }, // Measure: 36, Beat: 3: Sixteenth: 1
    { 568 , 1 , 2 , 17 },
    { 568 , 2 , 1 , 91 },
                                                        // Measure: 36, Beat: 3: Sixteenth: 2
    { 570 , 2 , 1 , 93 }, // Measure: 36, Beat: 3: Sixteenth: 3
                                                        // Measure: 36, Beat: 3: Sixteenth: 4
    { 572 , 0 , 1 , 45 }, // Measure: 36, Beat: 4: Sixteenth: 1
    { 572 , 1 , 2 , 0 },
    { 572 , 2 , 1 , 91 },
                                                        // Measure: 36, Beat: 4: Sixteenth: 2
    { 574 , 2 , 1 , 90 }, // Measure: 36, Beat: 4: Sixteenth: 3
                                                        // Measure: 36, Beat: 4: Sixteenth: 4
    { 576 , 0 , 1 , 38 }, // Measure: 37, Beat: 1: Sixteenth: 1
    { 576 , 1 , 1 , 62 },
    { 576 , 1 , 2 , 100 },
    { 576 , 2 , 1 , 62 },
    { 577 , 2 , 1 , 74 }, // Measure: 37, Beat: 1: Sixteenth: 2
    { 578 , 1 , 1 , 65 }, // Measure: 37, Beat: 1: Sixteenth: 3
    { 578 , 2 , 1 , 65 },
    { 579 , 2 , 1 , 77 }, // Measure: 37, Beat: 1: Sixteenth: 4
    { 580 , 0 , 1 , 50 }, // Measure: 37, Beat: 2: Sixteenth: 1
    { 580 , 1 , 1 , 64 },
    { 580 , 2 , 1 , 64 },
    { 581 , 2 , 1 , 76 }, // Measure: 37, Beat: 2: Sixteenth: 2
    { 582 , 1 , 1 , 65 }, // Measure: 37, Beat: 2: Sixteenth: 3
    { 582 , 2 , 1 , 65 },
    { 583 , 2 , 1 , 77 }, // Measure: 37, Beat: 2: Sixteenth: 4
    { 584 , 0 , 1 , 38 }, // Measure: 37, Beat: 3: Sixteenth: 1
    { 584 , 1 , 1 , 62 },
    { 584 , 2 , 1 , 62 },
    { 585 , 2 , 1 , 74 }, // Measure: 37, Beat: 3: Sixteenth: 2
    { 586 , 1 , 2 , 0 }, // Measure: 37, Beat: 3: Sixteenth: 3
    { 586 , 2 , 1 , 77 },
    { 587 , 2 , 1 , 89 }, // Measure: 37, Beat: 3: Sixteenth: 4
    { 588 , 0 , 1 , 50 }, // Measure: 37, Beat: 4: Sixteenth: 1
    { 588 , 2 , 1 , 76 },
    { 589 , 2 , 1 , 88 }, // Measure: 37, Beat: 4: Sixteenth: 2
    { 590 , 2 , 1 , 74 }, // Measure: 37, Beat: 4: Sixteenth: 3
    { 591 , 2 , 1 , 86 }, // Measure: 37, Beat: 4: Sixteenth: 4
    { 592 , 0 , 1 , 33 }, // Measure: 38, Beat: 1: Sixteenth: 1
    { 592 , 1 , 1 , 69 },
    { 592 , 1 , 2 , 100 },
    { 592 , 2 , 1 , 69 },
    { 593 , 2 , 1 , 81 }, // Measure: 38, Beat: 1: Sixteenth: 2
    { 594 , 1 , 1 , 72 }, // Measure: 38, Beat: 1: Sixteenth: 3
    { 594 , 2 , 1 , 72 },
    { 595 , 2 , 1 , 84 }, // Measure: 38, Beat: 1: Sixteenth: 4
    { 596 , 0 , 1 , 45 }, // Measure: 38, Beat: 2: Sixteenth: 1
    { 596 , 1 , 1 , 71 },
    { 596 , 2 , 1 , 71 },
    { 597 , 2 , 1 , 83 }, // Measure: 38, Beat: 2: Sixteenth: 2
    { 598 , 1 , 1 , 72 }, // Measure: 38, Beat: 2: Sixteenth: 3
    { 598 , 2 , 1 , 72 },
    { 599 , 2 , 1 , 84 }, // Measure: 38, Beat: 2: Sixteenth: 4
    { 600 , 0 , 1 , 33 }, // Measure: 38, Beat: 3: Sixteenth: 1
    { 600 , 1 , 1 , 69 },
    { 600 , 2 , 1 , 69 },
    { 601 , 2 , 1 , 81 }, // Measure: 38, Beat: 3: Sixteenth: 2
    { 602 , 1 , 2 , 0 }, // Measure: 38, Beat: 3: Sixteenth: 3
    { 602 , 2 , 1 , 84 },
    { 603 , 2 , 1 , 96 }, // Measure: 38, Beat: 3: Sixteenth: 4
    { 604 , 0 , 1 , 45 }, // Measure: 38, Beat: 4: Sixteenth: 1
    { 604 , 2 , 1 , 83 },
    { 605 , 2 , 1 , 95 }, // Measure: 38, Beat: 4: Sixteenth: 2
    { 606 , 2 , 1 , 81 }, // Measure: 38, Beat: 4: Sixteenth: 3
    { 607 , 2 , 1 , 93 }, // Measure: 38, Beat: 4: Sixteenth: 4
    { 608 , 0 , 1 , 36 }, // Measure: 39, Beat: 1: Sixteenth: 1
    { 608 , 1 , 1 , 72 },
    { 608 , 1 , 2 , 100 },
    { 608 , 2 , 1 , 72 },
    { 609 , 2 , 1 , 84 }, // Measure: 39, Beat: 1: Sixteenth: 2
    { 610 , 1 , 1 , 75 }, // Measure: 39, Beat: 1: Sixteenth: 3
    { 610 , 2 , 1 , 75 },
    { 611 , 2 , 1 , 87 }, // Measure: 39, Beat: 1: Sixteenth: 4
    { 612 , 0 , 1 , 48 }, // Measure: 39, Beat: 2: Sixteenth: 1
    { 612 , 1 , 1 , 74 },
    { 612 , 2 , 1 , 74 },
    { 613 , 2 , 1 , 86 }, // Measure: 39, Beat: 2: Sixteenth: 2
    { 614 , 1 , 1 , 75 }, // Measure: 39, Beat: 2: Sixteenth: 3
    { 614 , 2 , 1 , 75 },
    { 615 , 2 , 1 , 87 }, // Measure: 39, Beat: 2: Sixteenth: 4
    { 616 , 0 , 1 , 36 }, // Measure: 39, Beat: 3: Sixteenth: 1
    { 616 , 1 , 1 , 72 },
    { 616 , 2 , 1 , 72 },
    { 617 , 2 , 1 , 84 }, // Measure: 39, Beat: 3: Sixteenth: 2
    { 618 , 1 , 2 , 0 }, // Measure: 39, Beat: 3: Sixteenth: 3
    { 618 , 2 , 1 , 87 },
    { 619 , 2 , 1 , 99 }, // Measure: 39, Beat: 3: Sixteenth: 4
    { 620 , 0 , 1 , 48 }, // Measure: 39, Beat: 4: Sixteenth: 1
    { 620 , 2 , 1 , 86 },
    { 621 , 2 , 1 , 98 }, // Measure: 39, Beat: 4: Sixteenth: 2
    { 622 , 2 , 1 , 84 }, // Measure: 39, Beat: 4: Sixteenth: 3
    { 623 , 2 , 1 , 96 }, // Measure: 39, Beat: 4: Sixteenth: 4
    { 624 , 0 , 1 , 31 }, // Measure: 40, Beat: 1: Sixteenth: 1
    { 624 , 1 , 1 , 67 },
    { 624 , 1 , 2 , 100 },
    { 624 , 2 , 1 , 94 },
    { 625 , 2 , 1 , 106 }, // Measure: 40, Beat: 1: Sixteenth: 2
    { 626 , 1 , 1 , 70 }, // Measure: 40, Beat: 1: Sixteenth: 3
    { 626 , 2 , 1 , 93 },
    { 627 , 2 , 1 , 105 }, // Measure: 40, Beat: 1: Sixteenth: 4
    { 628 , 0 , 1 , 43 }, // Measure: 40, Beat: 2: Sixteenth: 1
    { 628 , 1 , 1 , 69 },
    { 628 , 2 , 1 , 91 },
    { 629 , 2 , 1 , 103 }, // Measure: 40, Beat: 2: Sixteenth: 2
    { 630 , 1 , 1 , 70 }, // Measure: 40, Beat: 2: Sixteenth: 3
    { 630 , 2 , 1 , 82 },
    { 631 , 2 , 1 , 94 }, // Measure: 40, Beat: 2: Sixteenth: 4
    { 632 , 0 , 1 , 31 }, // Measure: 40, Beat: 3: Sixteenth: 1
    { 632 , 1 , 1 , 67 },
    { 632 , 2 , 1 , 81 },
    { 633 , 2 , 1 , 93 }, // Measure: 40, Beat: 3: Sixteenth: 2
    { 634 , 1 , 2 , 0 }, // Measure: 40, Beat: 3: Sixteenth: 3
    { 634 , 2 , 1 , 79 },
    { 635 , 2 , 1 , 91 }, // Measure: 40, Beat: 3: Sixteenth: 4
    { 636 , 0 , 1 , 43 }, // Measure: 40, Beat: 4: Sixteenth: 1
    { 636 , 2 , 1 , 70 },
    { 637 , 2 , 1 , 82 }, // Measure: 40, Beat: 4: Sixteenth: 2
    { 638 , 2 , 1 , 69 }, // Measure: 40, Beat: 4: Sixteenth: 3
    { 639 , 2 , 1 , 81 }, // Measure: 40, Beat: 4: Sixteenth: 4
    { 640 , 0 , 1 , 38 }, // Measure: 41, Beat: 1: Sixteenth: 1
    { 640 , 1 , 1 , 62 },
    { 640 , 1 , 2 , 100 },
    { 640 , 2 , 1 , 62 },
    { 641 , 2 , 1 , 74 }, // Measure: 41, Beat: 1: Sixteenth: 2
    { 642 , 1 , 1 , 65 }, // Measure: 41, Beat: 1: Sixteenth: 3
    { 642 , 2 , 1 , 65 },
    { 643 , 2 , 1 , 77 }, // Measure: 41, Beat: 1: Sixteenth: 4
    { 644 , 0 , 1 , 50 }, // Measure: 41, Beat: 2: Sixteenth: 1
    { 644 , 1 , 1 , 64 },
    { 644 , 2 , 1 , 64 },
    { 645 , 2 , 1 , 76 }, // Measure: 41, Beat: 2: Sixteenth: 2
    { 646 , 1 , 1 , 65 }, // Measure: 41, Beat: 2: Sixteenth: 3
    { 646 , 2 , 1 , 65 },
    { 647 , 2 , 1 , 77 }, // Measure: 41, Beat: 2: Sixteenth: 4
    { 648 , 0 , 1 , 38 }, // Measure: 41, Beat: 3: Sixteenth: 1
    { 648 , 1 , 1 , 62 },
    { 648 , 2 , 1 , 62 },
    { 649 , 2 , 1 , 74 }, // Measure: 41, Beat: 3: Sixteenth: 2
    { 650 , 1 , 2 , 0 }, // Measure: 41, Beat: 3: Sixteenth: 3
    { 650 , 2 , 1 , 77 },
    { 651 , 2 , 1 , 89 }, // Measure: 41, Beat: 3: Sixteenth: 4
    { 652 , 0 , 1 , 50 }, // Measure: 41, Beat: 4: Sixteenth: 1
    { 652 , 2 , 1 , 76 },
    { 653 , 2 , 1 , 88 }, // Measure: 41, Beat: 4: Sixteenth: 2
    { 654 , 2 , 1 , 74 }, // Measure: 41, Beat: 4: Sixteenth: 3
    { 655 , 2 , 1 , 86 }, // Measure: 41, Beat: 4: Sixteenth: 4
    { 656 , 0 , 1 , 33 }, // Measure: 42, Beat: 1: Sixteenth: 1
    { 656 , 1 , 1 , 69 },
    { 656 , 1 , 2 , 100 },
    { 656 , 2 , 1 , 69 },
    { 657 , 2 , 1 , 81 }, // Measure: 42, Beat: 1: Sixteenth: 2
    { 658 , 1 , 1 , 72 }, // Measure: 42, Beat: 1: Sixteenth: 3
    { 658 , 2 , 1 , 72 },
    { 659 , 2 , 1 , 84 }, // Measure: 42, Beat: 1: Sixteenth: 4
    { 660 , 0 , 1 , 45 }, // Measure: 42, Beat: 2: Sixteenth: 1
    { 660 , 1 , 1 , 71 },
    { 660 , 2 , 1 , 71 },
    { 661 , 2 , 1 , 83 }, // Measure: 42, Beat: 2: Sixteenth: 2
    { 662 , 1 , 1 , 72 }, // Measure: 42, Beat: 2: Sixteenth: 3
    { 662 , 2 , 1 , 72 },
    { 663 , 2 , 1 , 84 }, // Measure: 42, Beat: 2: Sixteenth: 4
    { 664 , 0 , 1 , 33 }, // Measure: 42, Beat: 3: Sixteenth: 1
    { 664 , 1 , 1 , 69 },
    { 664 , 2 , 1 , 69 },
    { 665 , 2 , 1 , 81 }, // Measure: 42, Beat: 3: Sixteenth: 2
    { 666 , 1 , 2 , 0 }, // Measure: 42, Beat: 3: Sixteenth: 3
    { 666 , 2 , 1 , 84 },
    { 667 , 2 , 1 , 96 }, // Measure: 42, Beat: 3: Sixteenth: 4
    { 668 , 0 , 1 , 45 }, // Measure: 42, Beat: 4: Sixteenth: 1
    { 668 , 2 , 1 , 83 },
    { 669 , 2 , 1 , 95 }, // Measure: 42, Beat: 4: Sixteenth: 2
    { 670 , 2 , 1 , 81 }, // Measure: 42, Beat: 4: Sixteenth: 3
    { 671 , 2 , 1 , 93 }, // Measure: 42, Beat: 4: Sixteenth: 4
    { 672 , 0 , 1 , 36 }, // Measure: 43, Beat: 1: Sixteenth: 1
    { 672 , 1 , 1 , 72 },
    { 672 , 1 , 2 , 100 },
    { 672 , 2 , 1 , 72 },
    { 673 , 2 , 1 , 84 }, // Measure: 43, Beat: 1: Sixteenth: 2
    { 674 , 1 , 1 , 75 }, // Measure: 43, Beat: 1: Sixteenth: 3
    { 674 , 2 , 1 , 75 },
    { 675 , 2 , 1 , 87 }, // Measure: 43, Beat: 1: Sixteenth: 4
    { 676 , 0 , 1 , 48 }, // Measure: 43, Beat: 2: Sixteenth: 1
    { 676 , 1 , 1 , 74 },
    { 676 , 2 , 1 , 74 },
    { 677 , 2 , 1 , 86 }, // Measure: 43, Beat: 2: Sixteenth: 2
    { 678 , 1 , 1 , 75 }, // Measure: 43, Beat: 2: Sixteenth: 3
    { 678 , 2 , 1 , 75 },
    { 679 , 2 , 1 , 87 }, // Measure: 43, Beat: 2: Sixteenth: 4
    { 680 , 0 , 1 , 36 }, // Measure: 43, Beat: 3: Sixteenth: 1
    { 680 , 1 , 1 , 72 },
    { 680 , 2 , 1 , 72 },
    { 681 , 2 , 1 , 84 }, // Measure: 43, Beat: 3: Sixteenth: 2
    { 682 , 1 , 2 , 0 }, // Measure: 43, Beat: 3: Sixteenth: 3
    { 682 , 2 , 1 , 87 },
    { 683 , 2 , 1 , 99 }, // Measure: 43, Beat: 3: Sixteenth: 4
    { 684 , 0 , 1 , 48 }, // Measure: 43, Beat: 4: Sixteenth: 1
    { 684 , 2 , 1 , 86 },
    { 685 , 2 , 1 , 98 }, // Measure: 43, Beat: 4: Sixteenth: 2
    { 686 , 2 , 1 , 84 }, // Measure: 43, Beat: 4: Sixteenth: 3
    { 687 , 2 , 1 , 96 }, // Measure: 43, Beat: 4: Sixteenth: 4
    { 688 , 0 , 1 , 40 }, // Measure: 44, Beat: 1: Sixteenth: 1
    { 688 , 1 , 1 , 67 },
    { 688 , 1 , 2 , 100 },
    { 688 , 2 , 1 , 76 },
    { 689 , 2 , 1 , 88 }, // Measure: 44, Beat: 1: Sixteenth: 2
    { 690 , 1 , 1 , 70 }, // Measure: 44, Beat: 1: Sixteenth: 3
    { 690 , 2 , 1 , 79 },
    { 691 , 2 , 1 , 91 }, // Measure: 44, Beat: 1: Sixteenth: 4
    { 692 , 0 , 1 , 52 }, // Measure: 44, Beat: 2: Sixteenth: 1
    { 692 , 1 , 1 , 69 },
    { 692 , 2 , 1 , 78 },
    { 693 , 2 , 1 , 90 }, // Measure: 44, Beat: 2: Sixteenth: 2
    { 694 , 1 , 1 , 70 }, // Measure: 44, Beat: 2: Sixteenth: 3
    { 694 , 2 , 1 , 79 },
    { 695 , 2 , 1 , 91 }, // Measure: 44, Beat: 2: Sixteenth: 4
    { 696 , 0 , 1 , 40 }, // Measure: 44, Beat: 3: Sixteenth: 1
    { 696 , 1 , 1 , 67 },
    { 696 , 2 , 1 , 76 },
    { 697 , 2 , 1 , 88 }, // Measure: 44, Beat: 3: Sixteenth: 2
    { 698 , 1 , 2 , 0 }, // Measure: 44, Beat: 3: Sixteenth: 3
    { 698 , 2 , 1 , 79 },
    { 699 , 2 , 1 , 91 }, // Measure: 44, Beat: 3: Sixteenth: 4
    { 700 , 0 , 1 , 37 }, // Measure: 44, Beat: 4: Sixteenth: 1
    { 700 , 2 , 1 , 82 },
    { 701 , 2 , 1 , 94 }, // Measure: 44, Beat: 4: Sixteenth: 2
    { 702 , 2 , 1 , 85 }, // Measure: 44, Beat: 4: Sixteenth: 3
    { 703 , 2 , 1 , 97 }, // Measure: 44, Beat: 4: Sixteenth: 4
    { 704 , 0 , 1 , 38 }, // Measure: 45, Beat: 1: Sixteenth: 1
    { 704 , 1 , 1 , 78 },
    { 704 , 1 , 2 , 100 },
    { 704 , 2 , 1 , 86 },
    { 705 , 0 , 2 , 0 }, // Measure: 45, Beat: 1: Sixteenth: 2
    { 705 , 1 , 2 , 0 },
    { 705 , 2 , 2 , 0 },
    { 706 , 0 , 2 , 100 }, // Measure: 45, Beat: 1: Sixteenth: 3
    { 706 , 1 , 2 , 100 },
    { 706 , 2 , 2 , 100 },
                                                        // Measure: 45, Beat: 1: Sixteenth: 4
    { 708 , 0 , 2 , 0 }, // Measure: 45, Beat: 2: Sixteenth: 1
    { 708 , 1 , 2 , 0 },
    { 708 , 2 , 2 , 0 },
                                                        // Measure: 45, Beat: 2: Sixteenth: 2
    { 710 , 0 , 1 , 39 }, // Measure: 45, Beat: 2: Sixteenth: 3
    { 710 , 0 , 2 , 100 },
    { 710 , 1 , 1 , 79 },
    { 710 , 1 , 2 , 100 },
    { 710 , 2 , 1 , 87 },
    { 710 , 2 , 2 , 100 },
                                                        // Measure: 45, Beat: 2: Sixteenth: 4
    { 712 , 0 , 2 , 0 }, // Measure: 45, Beat: 3: Sixteenth: 1
    { 712 , 1 , 2 , 0 },
    { 712 , 2 , 2 , 0 },
                                                        // Measure: 45, Beat: 3: Sixteenth: 2
    { 714 , 0 , 1 , 38 }, // Measure: 45, Beat: 3: Sixteenth: 3
    { 714 , 0 , 2 , 100 },
    { 714 , 1 , 1 , 78 },
    { 714 , 1 , 2 , 100 },
    { 714 , 2 , 1 , 86 },
    { 714 , 2 , 2 , 100 },
                                                        // Measure: 45, Beat: 3: Sixteenth: 4
    { 716 , 0 , 2 , 0 }, // Measure: 45, Beat: 4: Sixteenth: 1
    { 716 , 1 , 2 , 0 },
    { 716 , 2 , 2 , 0 },
                                                        // Measure: 45, Beat: 4: Sixteenth: 2
    { 718 , 0 , 1 , 37 }, // Measure: 45, Beat: 4: Sixteenth: 3
    { 718 , 0 , 2 , 100 },
    { 718 , 1 , 1 , 75 },
    { 718 , 1 , 2 , 100 },
    { 718 , 2 , 1 , 85 },
    { 718 , 2 , 2 , 100 },
                                                        // Measure: 45, Beat: 4: Sixteenth: 4
    { 720 , 0 , 1 , 38 }, // Measure: 46, Beat: 1: Sixteenth: 1
    { 720 , 1 , 1 , 74 },
    { 720 , 2 , 1 , 86 },
    { 721 , 1 , 2 , 0 }, // Measure: 46, Beat: 1: Sixteenth: 2
    { 721 , 2 , 2 , 0 },
    { 722 , 1 , 1 , 85 }, // Measure: 46, Beat: 1: Sixteenth: 3
    { 722 , 1 , 2 , 100 },
    { 722 , 2 , 2 , 100 },
    { 723 , 1 , 1 , 90 }, // Measure: 46, Beat: 1: Sixteenth: 4
    { 723 , 2 , 1 , 91 },
    { 724 , 1 , 1 , 97 }, // Measure: 46, Beat: 2: Sixteenth: 1
    { 724 , 2 , 1 , 98 },
    { 725 , 1 , 2 , 0 }, // Measure: 46, Beat: 2: Sixteenth: 2
    { 725 , 2 , 2 , 0 },
    { 726 , 0 , 2 , 0 }, // Measure: 46, Beat: 2: Sixteenth: 3
                                                        // Measure: 46, Beat: 2: Sixteenth: 4
    { 728 , 0 , 1 , 50 }, // Measure: 46, Beat: 3: Sixteenth: 1
    { 728 , 0 , 2 , 100 },
    { 728 , 1 , 1 , 61 },
    { 728 , 1 , 2 , 100 },
                                                        // Measure: 46, Beat: 3: Sixteenth: 2
    { 730 , 0 , 1 , 48 }, // Measure: 46, Beat: 3: Sixteenth: 3
    { 730 , 1 , 1 , 62 },
    { 731 , 0 , 1 , 46 }, // Measure: 46, Beat: 3: Sixteenth: 4
    { 731 , 1 , 1 , 61 },
    { 732 , 0 , 1 , 45 }, // Measure: 46, Beat: 4: Sixteenth: 1
    { 732 , 1 , 1 , 62 },
    { 733 , 0 , 1 , 43 }, // Measure: 46, Beat: 4: Sixteenth: 2
    { 733 , 1 , 1 , 61 },
    { 734 , 0 , 1 , 38 }, // Measure: 46, Beat: 4: Sixteenth: 3
    { 734 , 1 , 1 , 62 },
                                                        // Measure: 46, Beat: 4: Sixteenth: 4
    { 736 , 0 , 2 , 0 }, // Measure: 47, Beat: 1: Sixteenth: 1
    { 736 , 1 , 2 , 0 },
    { 0, 0, 4, 0 }
};
DacNoteEvent The_M_U_L_E[] = {
    { 0 , 1 , 3 , 12 },
    { 0 , 2 , 3 , 25 },
    { 0 , 0 , 1 , 41 }, // Measure: 1, Beat: 1: Sixteenth: 1
    { 0 , 0 , 2 , 118 },
    { 0 , 2 , 1 , 53 },
    { 0 , 2 , 2 , 118 },
    { 1 , 2 , 2 , 0 }, // Measure: 1, Beat: 1: Sixteenth: 2
    { 2 , 0 , 1 , 53 }, // Measure: 1, Beat: 1: Sixteenth: 3
    { 2 , 2 , 1 , 65 },
    { 2 , 2 , 2 , 118 },
    { 3 , 2 , 2 , 0 }, // Measure: 1, Beat: 1: Sixteenth: 4
    { 4 , 0 , 1 , 33 }, // Measure: 1, Beat: 2: Sixteenth: 1
    { 4 , 2 , 1 , 45 },
    { 4 , 2 , 2 , 118 },
    { 5 , 2 , 2 , 0 }, // Measure: 1, Beat: 2: Sixteenth: 2
    { 6 , 0 , 1 , 45 }, // Measure: 1, Beat: 2: Sixteenth: 3
    { 6 , 2 , 1 , 57 },
    { 6 , 2 , 2 , 118 },
    { 7 , 2 , 2 , 0 }, // Measure: 1, Beat: 2: Sixteenth: 4
    { 8 , 0 , 1 , 34 }, // Measure: 1, Beat: 3: Sixteenth: 1
    { 8 , 2 , 1 , 46 },
    { 8 , 2 , 2 , 118 },
    { 9 , 2 , 2 , 0 }, // Measure: 1, Beat: 3: Sixteenth: 2
    { 10 , 0 , 1 , 46 }, // Measure: 1, Beat: 3: Sixteenth: 3
    { 10 , 2 , 1 , 58 },
    { 10 , 2 , 2 , 118 },
    { 11 , 2 , 2 , 0 }, // Measure: 1, Beat: 3: Sixteenth: 4
    { 12 , 0 , 1 , 35 }, // Measure: 1, Beat: 4: Sixteenth: 1
    { 12 , 2 , 1 , 47 },
    { 12 , 2 , 2 , 118 },
    { 13 , 2 , 2 , 0 }, // Measure: 1, Beat: 4: Sixteenth: 2
    { 14 , 0 , 1 , 47 }, // Measure: 1, Beat: 4: Sixteenth: 3
    { 14 , 2 , 1 , 59 },
    { 14 , 2 , 2 , 118 },
    { 15 , 2 , 2 , 0 }, // Measure: 1, Beat: 4: Sixteenth: 4
    { 16 , 0 , 1 , 36 }, // Measure: 2, Beat: 1: Sixteenth: 1
    { 16 , 2 , 1 , 48 },
    { 16 , 2 , 2 , 118 },
    { 17 , 2 , 2 , 0 }, // Measure: 2, Beat: 1: Sixteenth: 2
    { 18 , 0 , 1 , 48 }, // Measure: 2, Beat: 1: Sixteenth: 3
    { 18 , 2 , 1 , 60 },
    { 18 , 2 , 2 , 118 },
    { 19 , 2 , 2 , 0 }, // Measure: 2, Beat: 1: Sixteenth: 4
    { 20 , 0 , 1 , 38 }, // Measure: 2, Beat: 2: Sixteenth: 1
    { 20 , 2 , 1 , 50 },
    { 20 , 2 , 2 , 118 },
    { 21 , 2 , 2 , 0 }, // Measure: 2, Beat: 2: Sixteenth: 2
    { 22 , 0 , 1 , 50 }, // Measure: 2, Beat: 2: Sixteenth: 3
    { 22 , 2 , 1 , 62 },
    { 22 , 2 , 2 , 118 },
    { 23 , 2 , 2 , 0 }, // Measure: 2, Beat: 2: Sixteenth: 4
    { 24 , 0 , 1 , 39 }, // Measure: 2, Beat: 3: Sixteenth: 1
    { 24 , 2 , 1 , 51 },
    { 24 , 2 , 2 , 118 },
    { 25 , 2 , 2 , 0 }, // Measure: 2, Beat: 3: Sixteenth: 2
    { 26 , 0 , 1 , 51 }, // Measure: 2, Beat: 3: Sixteenth: 3
    { 26 , 2 , 1 , 63 },
    { 26 , 2 , 2 , 118 },
    { 27 , 2 , 2 , 0 }, // Measure: 2, Beat: 3: Sixteenth: 4
    { 28 , 0 , 1 , 40 }, // Measure: 2, Beat: 4: Sixteenth: 1
    { 28 , 2 , 1 , 52 },
    { 28 , 2 , 2 , 118 },
    { 29 , 2 , 2 , 0 }, // Measure: 2, Beat: 4: Sixteenth: 2
    { 30 , 0 , 1 , 52 }, // Measure: 2, Beat: 4: Sixteenth: 3
    { 30 , 2 , 1 , 64 },
    { 30 , 2 , 2 , 118 },
    { 31 , 2 , 2 , 0 }, // Measure: 2, Beat: 4: Sixteenth: 4
    { 32 , 0 , 1 , 41 }, // Measure: 3, Beat: 1: Sixteenth: 1
    { 32 , 2 , 1 , 53 },
    { 32 , 2 , 2 , 118 },
    { 33 , 2 , 2 , 0 }, // Measure: 3, Beat: 1: Sixteenth: 2
    { 34 , 0 , 1 , 53 }, // Measure: 3, Beat: 1: Sixteenth: 3
    { 34 , 2 , 1 , 65 },
    { 34 , 2 , 2 , 118 },
    { 35 , 2 , 2 , 0 }, // Measure: 3, Beat: 1: Sixteenth: 4
    { 36 , 0 , 1 , 33 }, // Measure: 3, Beat: 2: Sixteenth: 1
    { 36 , 2 , 1 , 45 },
    { 36 , 2 , 2 , 118 },
    { 37 , 2 , 2 , 0 }, // Measure: 3, Beat: 2: Sixteenth: 2
    { 38 , 0 , 1 , 45 }, // Measure: 3, Beat: 2: Sixteenth: 3
    { 38 , 2 , 1 , 57 },
    { 38 , 2 , 2 , 118 },
    { 39 , 2 , 2 , 0 }, // Measure: 3, Beat: 2: Sixteenth: 4
    { 40 , 0 , 1 , 34 }, // Measure: 3, Beat: 3: Sixteenth: 1
    { 40 , 2 , 1 , 46 },
    { 40 , 2 , 2 , 118 },
    { 41 , 2 , 2 , 0 }, // Measure: 3, Beat: 3: Sixteenth: 2
    { 42 , 0 , 1 , 46 }, // Measure: 3, Beat: 3: Sixteenth: 3
    { 42 , 2 , 1 , 58 },
    { 42 , 2 , 2 , 118 },
    { 43 , 2 , 2 , 0 }, // Measure: 3, Beat: 3: Sixteenth: 4
    { 44 , 0 , 1 , 35 }, // Measure: 3, Beat: 4: Sixteenth: 1
    { 44 , 2 , 1 , 47 },
    { 44 , 2 , 2 , 118 },
    { 45 , 2 , 2 , 0 }, // Measure: 3, Beat: 4: Sixteenth: 2
    { 46 , 0 , 1 , 47 }, // Measure: 3, Beat: 4: Sixteenth: 3
    { 46 , 2 , 1 , 59 },
    { 46 , 2 , 2 , 118 },
    { 47 , 2 , 2 , 0 }, // Measure: 3, Beat: 4: Sixteenth: 4
    { 48 , 0 , 1 , 36 }, // Measure: 4, Beat: 1: Sixteenth: 1
    { 48 , 2 , 1 , 48 },
    { 48 , 2 , 2 , 118 },
    { 49 , 2 , 2 , 0 }, // Measure: 4, Beat: 1: Sixteenth: 2
    { 50 , 0 , 1 , 48 }, // Measure: 4, Beat: 1: Sixteenth: 3
    { 50 , 2 , 1 , 60 },
    { 50 , 2 , 2 , 118 },
    { 51 , 2 , 2 , 0 }, // Measure: 4, Beat: 1: Sixteenth: 4
    { 52 , 0 , 1 , 38 }, // Measure: 4, Beat: 2: Sixteenth: 1
    { 52 , 2 , 1 , 50 },
    { 52 , 2 , 2 , 118 },
    { 53 , 2 , 2 , 0 }, // Measure: 4, Beat: 2: Sixteenth: 2
    { 54 , 0 , 1 , 50 }, // Measure: 4, Beat: 2: Sixteenth: 3
    { 54 , 2 , 1 , 62 },
    { 54 , 2 , 2 , 118 },
    { 55 , 2 , 2 , 0 }, // Measure: 4, Beat: 2: Sixteenth: 4
    { 56 , 0 , 1 , 39 }, // Measure: 4, Beat: 3: Sixteenth: 1
    { 56 , 2 , 1 , 51 },
    { 56 , 2 , 2 , 118 },
    { 57 , 2 , 2 , 0 }, // Measure: 4, Beat: 3: Sixteenth: 2
    { 58 , 0 , 1 , 51 }, // Measure: 4, Beat: 3: Sixteenth: 3
    { 58 , 2 , 1 , 63 },
    { 58 , 2 , 2 , 118 },
    { 59 , 2 , 2 , 0 }, // Measure: 4, Beat: 3: Sixteenth: 4
    { 60 , 0 , 1 , 40 }, // Measure: 4, Beat: 4: Sixteenth: 1
    { 60 , 2 , 1 , 52 },
    { 60 , 2 , 2 , 118 },
    { 61 , 2 , 2 , 0 }, // Measure: 4, Beat: 4: Sixteenth: 2
    { 62 , 0 , 1 , 52 }, // Measure: 4, Beat: 4: Sixteenth: 3
    { 62 , 2 , 1 , 64 },
    { 62 , 2 , 2 , 118 },
    { 63 , 2 , 2 , 0 }, // Measure: 4, Beat: 4: Sixteenth: 4
    { 64 , 0 , 1 , 41 }, // Measure: 5, Beat: 1: Sixteenth: 1
    { 64 , 1 , 1 , 72 },
    { 64 , 1 , 2 , 118 },
    { 65 , 1 , 2 , 0 }, // Measure: 5, Beat: 1: Sixteenth: 2
    { 66 , 0 , 1 , 53 }, // Measure: 5, Beat: 1: Sixteenth: 3
    { 66 , 1 , 2 , 118 },
    { 66 , 2 , 1 , 72 },
    { 66 , 2 , 2 , 78 },
    { 67 , 2 , 2 , 0 }, // Measure: 5, Beat: 1: Sixteenth: 4
    { 68 , 0 , 1 , 33 }, // Measure: 5, Beat: 2: Sixteenth: 1
    { 68 , 1 , 1 , 77 },
    { 68 , 2 , 2 , 78 },
                                                        // Measure: 5, Beat: 2: Sixteenth: 2
    { 70 , 0 , 1 , 45 }, // Measure: 5, Beat: 2: Sixteenth: 3
    { 70 , 2 , 1 , 77 },
                                                        // Measure: 5, Beat: 2: Sixteenth: 4
    { 72 , 0 , 1 , 34 }, // Measure: 5, Beat: 3: Sixteenth: 1
                                                        // Measure: 5, Beat: 3: Sixteenth: 2
    { 74 , 0 , 1 , 46 }, // Measure: 5, Beat: 3: Sixteenth: 3
    { 74 , 1 , 1 , 72 },
    { 75 , 1 , 1 , 77 }, // Measure: 5, Beat: 3: Sixteenth: 4
    { 76 , 0 , 1 , 35 }, // Measure: 5, Beat: 4: Sixteenth: 1
    { 76 , 1 , 1 , 81 },
    { 76 , 2 , 1 , 72 },
    { 77 , 1 , 1 , 79 }, // Measure: 5, Beat: 4: Sixteenth: 2
    { 77 , 2 , 1 , 77 },
    { 78 , 0 , 1 , 47 }, // Measure: 5, Beat: 4: Sixteenth: 3
    { 78 , 1 , 1 , 77 },
    { 78 , 2 , 1 , 81 },
    { 79 , 2 , 1 , 79 }, // Measure: 5, Beat: 4: Sixteenth: 4
    { 80 , 0 , 1 , 39 }, // Measure: 6, Beat: 1: Sixteenth: 1
    { 80 , 1 , 1 , 75 },
    { 80 , 2 , 1 , 77 },
    { 81 , 1 , 2 , 0 }, // Measure: 6, Beat: 1: Sixteenth: 2
    { 82 , 0 , 1 , 51 }, // Measure: 6, Beat: 1: Sixteenth: 3
    { 82 , 1 , 2 , 118 },
    { 82 , 2 , 1 , 75 },
    { 83 , 2 , 2 , 0 }, // Measure: 6, Beat: 1: Sixteenth: 4
    { 84 , 0 , 1 , 37 }, // Measure: 6, Beat: 2: Sixteenth: 1
    { 84 , 1 , 1 , 82 },
    { 84 , 2 , 2 , 78 },
                                                        // Measure: 6, Beat: 2: Sixteenth: 2
    { 86 , 0 , 1 , 49 }, // Measure: 6, Beat: 2: Sixteenth: 3
    { 86 , 2 , 1 , 82 },
                                                        // Measure: 6, Beat: 2: Sixteenth: 4
    { 88 , 0 , 1 , 39 }, // Measure: 6, Beat: 3: Sixteenth: 1
                                                        // Measure: 6, Beat: 3: Sixteenth: 2
    { 90 , 0 , 1 , 51 }, // Measure: 6, Beat: 3: Sixteenth: 3
    { 90 , 1 , 1 , 75 },
    { 91 , 1 , 1 , 79 }, // Measure: 6, Beat: 3: Sixteenth: 4
    { 92 , 0 , 1 , 37 }, // Measure: 6, Beat: 4: Sixteenth: 1
    { 92 , 1 , 1 , 82 },
    { 92 , 2 , 1 , 75 },
    { 93 , 1 , 1 , 81 }, // Measure: 6, Beat: 4: Sixteenth: 2
    { 93 , 2 , 1 , 79 },
    { 94 , 0 , 1 , 49 }, // Measure: 6, Beat: 4: Sixteenth: 3
    { 94 , 1 , 1 , 79 },
    { 94 , 2 , 1 , 82 },
    { 95 , 1 , 2 , 0 }, // Measure: 6, Beat: 4: Sixteenth: 4
    { 95 , 2 , 1 , 81 },
    { 96 , 0 , 1 , 41 }, // Measure: 7, Beat: 1: Sixteenth: 1
    { 96 , 1 , 1 , 72 },
    { 96 , 1 , 2 , 118 },
    { 96 , 2 , 1 , 79 },
    { 97 , 1 , 2 , 0 }, // Measure: 7, Beat: 1: Sixteenth: 2
    { 97 , 2 , 2 , 0 },
    { 98 , 0 , 1 , 53 }, // Measure: 7, Beat: 1: Sixteenth: 3
    { 98 , 1 , 2 , 118 },
    { 98 , 2 , 1 , 72 },
    { 98 , 2 , 2 , 78 },
    { 99 , 2 , 2 , 0 }, // Measure: 7, Beat: 1: Sixteenth: 4
    { 100 , 0 , 1 , 33 }, // Measure: 7, Beat: 2: Sixteenth: 1
    { 100 , 1 , 1 , 77 },
    { 100 , 2 , 2 , 78 },
                                                        // Measure: 7, Beat: 2: Sixteenth: 2
    { 102 , 0 , 1 , 45 }, // Measure: 7, Beat: 2: Sixteenth: 3
    { 102 , 2 , 1 , 77 },
                                                        // Measure: 7, Beat: 2: Sixteenth: 4
    { 104 , 0 , 1 , 34 }, // Measure: 7, Beat: 3: Sixteenth: 1
                                                        // Measure: 7, Beat: 3: Sixteenth: 2
    { 106 , 0 , 1 , 46 }, // Measure: 7, Beat: 3: Sixteenth: 3
    { 106 , 1 , 1 , 72 },
    { 107 , 1 , 1 , 77 }, // Measure: 7, Beat: 3: Sixteenth: 4
    { 108 , 0 , 1 , 35 }, // Measure: 7, Beat: 4: Sixteenth: 1
    { 108 , 1 , 1 , 81 },
    { 108 , 2 , 1 , 72 },
    { 109 , 1 , 1 , 79 }, // Measure: 7, Beat: 4: Sixteenth: 2
    { 109 , 2 , 1 , 77 },
    { 110 , 0 , 1 , 47 }, // Measure: 7, Beat: 4: Sixteenth: 3
    { 110 , 1 , 1 , 77 },
    { 110 , 2 , 1 , 81 },
    { 111 , 2 , 1 , 79 }, // Measure: 7, Beat: 4: Sixteenth: 4
    { 112 , 0 , 1 , 39 }, // Measure: 8, Beat: 1: Sixteenth: 1
    { 112 , 1 , 1 , 75 },
    { 112 , 2 , 1 , 77 },
                                                        // Measure: 8, Beat: 1: Sixteenth: 2
    { 114 , 0 , 1 , 51 }, // Measure: 8, Beat: 1: Sixteenth: 3
    { 114 , 2 , 1 , 75 },
                                                        // Measure: 8, Beat: 1: Sixteenth: 4
    { 116 , 0 , 1 , 37 }, // Measure: 8, Beat: 2: Sixteenth: 1
                                                        // Measure: 8, Beat: 2: Sixteenth: 2
    { 118 , 0 , 1 , 49 }, // Measure: 8, Beat: 2: Sixteenth: 3
                                                        // Measure: 8, Beat: 2: Sixteenth: 4
    { 120 , 0 , 1 , 39 }, // Measure: 8, Beat: 3: Sixteenth: 1
                                                        // Measure: 8, Beat: 3: Sixteenth: 2
    { 122 , 0 , 1 , 51 }, // Measure: 8, Beat: 3: Sixteenth: 3
                                                        // Measure: 8, Beat: 3: Sixteenth: 4
    { 124 , 0 , 1 , 37 }, // Measure: 8, Beat: 4: Sixteenth: 1
                                                        // Measure: 8, Beat: 4: Sixteenth: 2
    { 126 , 0 , 1 , 49 }, // Measure: 8, Beat: 4: Sixteenth: 3
    { 126 , 1 , 2 , 0 },
                                                        // Measure: 8, Beat: 4: Sixteenth: 4
    { 128 , 0 , 1 , 41 }, // Measure: 9, Beat: 1: Sixteenth: 1
    { 128 , 1 , 1 , 72 },
    { 128 , 1 , 2 , 118 },
    { 128 , 2 , 2 , 0 },
    { 129 , 1 , 2 , 0 }, // Measure: 9, Beat: 1: Sixteenth: 2
    { 130 , 0 , 1 , 53 }, // Measure: 9, Beat: 1: Sixteenth: 3
    { 130 , 1 , 2 , 118 },
    { 130 , 2 , 1 , 72 },
    { 130 , 2 , 2 , 78 },
    { 131 , 2 , 2 , 0 }, // Measure: 9, Beat: 1: Sixteenth: 4
    { 132 , 0 , 1 , 33 }, // Measure: 9, Beat: 2: Sixteenth: 1
    { 132 , 1 , 1 , 77 },
    { 132 , 2 , 2 , 78 },
                                                        // Measure: 9, Beat: 2: Sixteenth: 2
    { 134 , 0 , 1 , 45 }, // Measure: 9, Beat: 2: Sixteenth: 3
    { 134 , 2 , 1 , 77 },
                                                        // Measure: 9, Beat: 2: Sixteenth: 4
    { 136 , 0 , 1 , 34 }, // Measure: 9, Beat: 3: Sixteenth: 1
                                                        // Measure: 9, Beat: 3: Sixteenth: 2
    { 138 , 0 , 1 , 46 }, // Measure: 9, Beat: 3: Sixteenth: 3
    { 138 , 1 , 1 , 72 },
    { 139 , 1 , 1 , 77 }, // Measure: 9, Beat: 3: Sixteenth: 4
    { 140 , 0 , 1 , 35 }, // Measure: 9, Beat: 4: Sixteenth: 1
    { 140 , 1 , 1 , 81 },
    { 140 , 2 , 1 , 72 },
    { 141 , 1 , 1 , 79 }, // Measure: 9, Beat: 4: Sixteenth: 2
    { 141 , 2 , 1 , 77 },
    { 142 , 0 , 1 , 47 }, // Measure: 9, Beat: 4: Sixteenth: 3
    { 142 , 1 , 1 , 77 },
    { 142 , 2 , 1 , 81 },
    { 143 , 2 , 1 , 79 }, // Measure: 9, Beat: 4: Sixteenth: 4
    { 144 , 0 , 1 , 39 }, // Measure: 10, Beat: 1: Sixteenth: 1
    { 144 , 1 , 1 , 75 },
    { 144 , 2 , 1 , 77 },
    { 145 , 1 , 2 , 0 }, // Measure: 10, Beat: 1: Sixteenth: 2
    { 146 , 0 , 1 , 51 }, // Measure: 10, Beat: 1: Sixteenth: 3
    { 146 , 1 , 2 , 118 },
    { 146 , 2 , 1 , 75 },
    { 147 , 2 , 2 , 0 }, // Measure: 10, Beat: 1: Sixteenth: 4
    { 148 , 0 , 1 , 37 }, // Measure: 10, Beat: 2: Sixteenth: 1
    { 148 , 1 , 1 , 82 },
    { 148 , 2 , 2 , 78 },
                                                        // Measure: 10, Beat: 2: Sixteenth: 2
    { 150 , 0 , 1 , 49 }, // Measure: 10, Beat: 2: Sixteenth: 3
    { 150 , 2 , 1 , 82 },
                                                        // Measure: 10, Beat: 2: Sixteenth: 4
    { 152 , 0 , 1 , 39 }, // Measure: 10, Beat: 3: Sixteenth: 1
                                                        // Measure: 10, Beat: 3: Sixteenth: 2
    { 154 , 0 , 1 , 51 }, // Measure: 10, Beat: 3: Sixteenth: 3
    { 154 , 1 , 1 , 75 },
    { 155 , 1 , 1 , 79 }, // Measure: 10, Beat: 3: Sixteenth: 4
    { 156 , 0 , 1 , 37 }, // Measure: 10, Beat: 4: Sixteenth: 1
    { 156 , 1 , 1 , 82 },
    { 156 , 2 , 1 , 75 },
    { 157 , 1 , 1 , 81 }, // Measure: 10, Beat: 4: Sixteenth: 2
    { 157 , 2 , 1 , 79 },
    { 158 , 0 , 1 , 49 }, // Measure: 10, Beat: 4: Sixteenth: 3
    { 158 , 1 , 1 , 79 },
    { 158 , 2 , 1 , 82 },
    { 159 , 2 , 1 , 81 }, // Measure: 10, Beat: 4: Sixteenth: 4
    { 160 , 0 , 1 , 41 }, // Measure: 11, Beat: 1: Sixteenth: 1
    { 160 , 1 , 1 , 77 },
    { 160 , 2 , 1 , 79 },
    { 161 , 1 , 2 , 0 }, // Measure: 11, Beat: 1: Sixteenth: 2
    { 162 , 0 , 1 , 53 }, // Measure: 11, Beat: 1: Sixteenth: 3
    { 162 , 1 , 2 , 118 },
    { 162 , 2 , 1 , 77 },
    { 163 , 2 , 2 , 0 }, // Measure: 11, Beat: 1: Sixteenth: 4
    { 164 , 0 , 1 , 33 }, // Measure: 11, Beat: 2: Sixteenth: 1
    { 164 , 1 , 1 , 84 },
    { 164 , 2 , 2 , 78 },
                                                        // Measure: 11, Beat: 2: Sixteenth: 2
    { 166 , 0 , 1 , 45 }, // Measure: 11, Beat: 2: Sixteenth: 3
    { 166 , 2 , 1 , 84 },
                                                        // Measure: 11, Beat: 2: Sixteenth: 4
    { 168 , 0 , 1 , 34 }, // Measure: 11, Beat: 3: Sixteenth: 1
                                                        // Measure: 11, Beat: 3: Sixteenth: 2
    { 170 , 0 , 1 , 46 }, // Measure: 11, Beat: 3: Sixteenth: 3
    { 170 , 1 , 1 , 77 },
    { 171 , 1 , 1 , 81 }, // Measure: 11, Beat: 3: Sixteenth: 4
    { 172 , 0 , 1 , 35 }, // Measure: 11, Beat: 4: Sixteenth: 1
    { 172 , 1 , 1 , 84 },
    { 172 , 2 , 1 , 77 },
    { 173 , 1 , 1 , 82 }, // Measure: 11, Beat: 4: Sixteenth: 2
    { 173 , 2 , 1 , 81 },
    { 174 , 0 , 1 , 47 }, // Measure: 11, Beat: 4: Sixteenth: 3
    { 174 , 1 , 1 , 81 },
    { 174 , 2 , 1 , 84 },
    { 175 , 2 , 1 , 82 }, // Measure: 11, Beat: 4: Sixteenth: 4
    { 176 , 0 , 1 , 39 }, // Measure: 12, Beat: 1: Sixteenth: 1
    { 176 , 1 , 1 , 79 },
    { 176 , 2 , 1 , 81 },
                                                        // Measure: 12, Beat: 1: Sixteenth: 2
    { 178 , 0 , 1 , 51 }, // Measure: 12, Beat: 1: Sixteenth: 3
    { 178 , 2 , 1 , 79 },
                                                        // Measure: 12, Beat: 1: Sixteenth: 4
    { 180 , 0 , 1 , 37 }, // Measure: 12, Beat: 2: Sixteenth: 1
                                                        // Measure: 12, Beat: 2: Sixteenth: 2
    { 182 , 0 , 1 , 49 }, // Measure: 12, Beat: 2: Sixteenth: 3
                                                        // Measure: 12, Beat: 2: Sixteenth: 4
    { 184 , 0 , 1 , 39 }, // Measure: 12, Beat: 3: Sixteenth: 1
                                                        // Measure: 12, Beat: 3: Sixteenth: 2
    { 186 , 0 , 1 , 51 }, // Measure: 12, Beat: 3: Sixteenth: 3
    { 187 , 1 , 2 , 0 }, // Measure: 12, Beat: 3: Sixteenth: 4
    { 188 , 0 , 1 , 37 }, // Measure: 12, Beat: 4: Sixteenth: 1
    { 189 , 2 , 2 , 0 }, // Measure: 12, Beat: 4: Sixteenth: 2
    { 190 , 0 , 1 , 49 }, // Measure: 12, Beat: 4: Sixteenth: 3
                                                        // Measure: 12, Beat: 4: Sixteenth: 4
    { 192 , 0 , 1 , 41 }, // Measure: 13, Beat: 1: Sixteenth: 1
    { 192 , 1 , 1 , 89 },
    { 192 , 1 , 2 , 118 },
    { 193 , 1 , 2 , 0 }, // Measure: 13, Beat: 1: Sixteenth: 2
    { 194 , 0 , 2 , 0 }, // Measure: 13, Beat: 1: Sixteenth: 3
    { 194 , 1 , 1 , 84 },
    { 194 , 1 , 2 , 118 },
    { 195 , 1 , 2 , 0 }, // Measure: 13, Beat: 1: Sixteenth: 4
    { 195 , 2 , 1 , 89 },
    { 195 , 2 , 2 , 78 },
    { 196 , 1 , 1 , 89 }, // Measure: 13, Beat: 2: Sixteenth: 1
    { 196 , 1 , 2 , 118 },
    { 196 , 2 , 2 , 0 },
    { 197 , 1 , 2 , 0 }, // Measure: 13, Beat: 2: Sixteenth: 2
    { 197 , 2 , 1 , 84 },
    { 197 , 2 , 2 , 78 },
    { 198 , 0 , 1 , 53 }, // Measure: 13, Beat: 2: Sixteenth: 3
    { 198 , 0 , 2 , 118 },
    { 198 , 1 , 1 , 84 },
    { 198 , 1 , 2 , 118 },
    { 198 , 2 , 2 , 0 },
    { 199 , 1 , 2 , 0 }, // Measure: 13, Beat: 2: Sixteenth: 4
    { 199 , 2 , 1 , 89 },
    { 199 , 2 , 2 , 78 },
    { 200 , 0 , 1 , 41 }, // Measure: 13, Beat: 3: Sixteenth: 1
    { 200 , 2 , 2 , 0 },
    { 201 , 2 , 1 , 84 }, // Measure: 13, Beat: 3: Sixteenth: 2
    { 201 , 2 , 2 , 78 },
    { 202 , 0 , 2 , 0 }, // Measure: 13, Beat: 3: Sixteenth: 3
    { 202 , 1 , 2 , 118 },
    { 202 , 2 , 2 , 0 },
    { 203 , 1 , 2 , 0 }, // Measure: 13, Beat: 3: Sixteenth: 4
    { 204 , 1 , 1 , 89 }, // Measure: 13, Beat: 4: Sixteenth: 1
    { 204 , 1 , 2 , 118 },
    { 205 , 1 , 2 , 0 }, // Measure: 13, Beat: 4: Sixteenth: 2
    { 205 , 2 , 2 , 78 },
    { 206 , 1 , 1 , 84 }, // Measure: 13, Beat: 4: Sixteenth: 3
    { 206 , 1 , 2 , 118 },
    { 206 , 2 , 2 , 0 },
    { 207 , 1 , 2 , 0 }, // Measure: 13, Beat: 4: Sixteenth: 4
    { 207 , 2 , 1 , 89 },
    { 207 , 2 , 2 , 78 },
    { 208 , 0 , 1 , 39 }, // Measure: 14, Beat: 1: Sixteenth: 1
    { 208 , 0 , 2 , 118 },
    { 208 , 1 , 1 , 87 },
    { 208 , 1 , 2 , 118 },
    { 208 , 2 , 2 , 0 },
    { 209 , 1 , 2 , 0 }, // Measure: 14, Beat: 1: Sixteenth: 2
    { 209 , 2 , 1 , 84 },
    { 209 , 2 , 2 , 78 },
    { 210 , 0 , 2 , 0 }, // Measure: 14, Beat: 1: Sixteenth: 3
    { 210 , 1 , 1 , 82 },
    { 210 , 1 , 2 , 118 },
    { 210 , 2 , 2 , 0 },
    { 211 , 1 , 2 , 0 }, // Measure: 14, Beat: 1: Sixteenth: 4
    { 211 , 2 , 1 , 87 },
    { 211 , 2 , 2 , 78 },
    { 212 , 1 , 1 , 87 }, // Measure: 14, Beat: 2: Sixteenth: 1
    { 212 , 1 , 2 , 118 },
    { 212 , 2 , 2 , 0 },
    { 213 , 1 , 2 , 0 }, // Measure: 14, Beat: 2: Sixteenth: 2
    { 213 , 2 , 1 , 82 },
    { 213 , 2 , 2 , 78 },
    { 214 , 0 , 1 , 51 }, // Measure: 14, Beat: 2: Sixteenth: 3
    { 214 , 0 , 2 , 118 },
    { 214 , 1 , 1 , 82 },
    { 214 , 1 , 2 , 118 },
    { 214 , 2 , 2 , 0 },
    { 215 , 1 , 2 , 0 }, // Measure: 14, Beat: 2: Sixteenth: 4
    { 215 , 2 , 1 , 87 },
    { 215 , 2 , 2 , 78 },
    { 216 , 0 , 1 , 39 }, // Measure: 14, Beat: 3: Sixteenth: 1
    { 216 , 2 , 2 , 0 },
    { 217 , 2 , 1 , 82 }, // Measure: 14, Beat: 3: Sixteenth: 2
    { 217 , 2 , 2 , 78 },
    { 218 , 0 , 2 , 0 }, // Measure: 14, Beat: 3: Sixteenth: 3
    { 218 , 1 , 2 , 118 },
    { 218 , 2 , 2 , 0 },
    { 219 , 1 , 2 , 0 }, // Measure: 14, Beat: 3: Sixteenth: 4
    { 220 , 1 , 1 , 87 }, // Measure: 14, Beat: 4: Sixteenth: 1
    { 220 , 1 , 2 , 118 },
    { 221 , 1 , 2 , 0 }, // Measure: 14, Beat: 4: Sixteenth: 2
    { 221 , 2 , 2 , 78 },
    { 222 , 1 , 1 , 82 }, // Measure: 14, Beat: 4: Sixteenth: 3
    { 222 , 1 , 2 , 118 },
    { 222 , 2 , 2 , 0 },
    { 223 , 1 , 2 , 0 }, // Measure: 14, Beat: 4: Sixteenth: 4
    { 223 , 2 , 1 , 87 },
    { 223 , 2 , 2 , 78 },
    { 224 , 0 , 1 , 37 }, // Measure: 15, Beat: 1: Sixteenth: 1
    { 224 , 0 , 2 , 118 },
    { 224 , 1 , 1 , 85 },
    { 224 , 1 , 2 , 118 },
    { 224 , 2 , 2 , 0 },
    { 225 , 1 , 2 , 0 }, // Measure: 15, Beat: 1: Sixteenth: 2
    { 225 , 2 , 1 , 82 },
    { 225 , 2 , 2 , 78 },
    { 226 , 0 , 2 , 0 }, // Measure: 15, Beat: 1: Sixteenth: 3
    { 226 , 1 , 1 , 80 },
    { 226 , 1 , 2 , 118 },
    { 226 , 2 , 2 , 0 },
    { 227 , 1 , 2 , 0 }, // Measure: 15, Beat: 1: Sixteenth: 4
    { 227 , 2 , 1 , 85 },
    { 227 , 2 , 2 , 78 },
    { 228 , 1 , 1 , 85 }, // Measure: 15, Beat: 2: Sixteenth: 1
    { 228 , 1 , 2 , 118 },
    { 228 , 2 , 2 , 0 },
    { 229 , 1 , 2 , 0 }, // Measure: 15, Beat: 2: Sixteenth: 2
    { 229 , 2 , 1 , 80 },
    { 229 , 2 , 2 , 78 },
    { 230 , 0 , 1 , 49 }, // Measure: 15, Beat: 2: Sixteenth: 3
    { 230 , 0 , 2 , 118 },
    { 230 , 1 , 1 , 80 },
    { 230 , 1 , 2 , 118 },
    { 230 , 2 , 2 , 0 },
    { 231 , 1 , 2 , 0 }, // Measure: 15, Beat: 2: Sixteenth: 4
    { 231 , 2 , 1 , 85 },
    { 231 , 2 , 2 , 78 },
    { 232 , 0 , 1 , 37 }, // Measure: 15, Beat: 3: Sixteenth: 1
    { 232 , 2 , 2 , 0 },
    { 233 , 2 , 1 , 80 }, // Measure: 15, Beat: 3: Sixteenth: 2
    { 233 , 2 , 2 , 78 },
    { 234 , 0 , 2 , 0 }, // Measure: 15, Beat: 3: Sixteenth: 3
    { 234 , 1 , 2 , 118 },
    { 234 , 2 , 2 , 0 },
    { 235 , 1 , 2 , 0 }, // Measure: 15, Beat: 3: Sixteenth: 4
    { 236 , 1 , 1 , 85 }, // Measure: 15, Beat: 4: Sixteenth: 1
    { 236 , 1 , 2 , 118 },
    { 237 , 1 , 2 , 0 }, // Measure: 15, Beat: 4: Sixteenth: 2
    { 237 , 2 , 2 , 78 },
    { 238 , 1 , 1 , 80 }, // Measure: 15, Beat: 4: Sixteenth: 3
    { 238 , 1 , 2 , 118 },
    { 238 , 2 , 2 , 0 },
    { 239 , 1 , 2 , 0 }, // Measure: 15, Beat: 4: Sixteenth: 4
    { 239 , 2 , 1 , 85 },
    { 239 , 2 , 2 , 78 },
    { 240 , 0 , 1 , 36 }, // Measure: 16, Beat: 1: Sixteenth: 1
    { 240 , 0 , 2 , 118 },
    { 240 , 1 , 1 , 84 },
    { 240 , 1 , 2 , 118 },
    { 240 , 2 , 2 , 0 },
    { 241 , 1 , 2 , 0 }, // Measure: 16, Beat: 1: Sixteenth: 2
    { 241 , 2 , 1 , 80 },
    { 241 , 2 , 2 , 78 },
    { 242 , 0 , 2 , 0 }, // Measure: 16, Beat: 1: Sixteenth: 3
    { 242 , 1 , 1 , 79 },
    { 242 , 1 , 2 , 118 },
    { 242 , 2 , 2 , 0 },
    { 243 , 1 , 2 , 0 }, // Measure: 16, Beat: 1: Sixteenth: 4
    { 243 , 2 , 1 , 84 },
    { 243 , 2 , 2 , 78 },
    { 244 , 1 , 1 , 84 }, // Measure: 16, Beat: 2: Sixteenth: 1
    { 244 , 1 , 2 , 118 },
    { 244 , 2 , 2 , 0 },
    { 245 , 1 , 2 , 0 }, // Measure: 16, Beat: 2: Sixteenth: 2
    { 245 , 2 , 1 , 79 },
    { 245 , 2 , 2 , 78 },
    { 246 , 0 , 1 , 48 }, // Measure: 16, Beat: 2: Sixteenth: 3
    { 246 , 0 , 2 , 118 },
    { 246 , 1 , 1 , 79 },
    { 246 , 1 , 2 , 118 },
    { 246 , 2 , 2 , 0 },
    { 247 , 1 , 2 , 0 }, // Measure: 16, Beat: 2: Sixteenth: 4
    { 247 , 2 , 1 , 84 },
    { 247 , 2 , 2 , 78 },
    { 248 , 0 , 1 , 36 }, // Measure: 16, Beat: 3: Sixteenth: 1
    { 248 , 2 , 2 , 0 },
    { 249 , 2 , 1 , 79 }, // Measure: 16, Beat: 3: Sixteenth: 2
    { 249 , 2 , 2 , 78 },
    { 250 , 0 , 2 , 0 }, // Measure: 16, Beat: 3: Sixteenth: 3
    { 250 , 1 , 2 , 118 },
    { 250 , 2 , 2 , 0 },
    { 251 , 1 , 2 , 0 }, // Measure: 16, Beat: 3: Sixteenth: 4
    { 252 , 1 , 1 , 84 }, // Measure: 16, Beat: 4: Sixteenth: 1
    { 252 , 1 , 2 , 118 },
    { 252 , 2 , 1 , 60 },
    { 252 , 2 , 2 , 115 },
    { 253 , 1 , 2 , 0 }, // Measure: 16, Beat: 4: Sixteenth: 2
    { 253 , 2 , 1 , 62 },
    { 254 , 1 , 1 , 79 }, // Measure: 16, Beat: 4: Sixteenth: 3
    { 254 , 1 , 2 , 118 },
    { 254 , 2 , 1 , 63 },
    { 255 , 1 , 2 , 0 }, // Measure: 16, Beat: 4: Sixteenth: 4
    { 255 , 2 , 1 , 64 },
    { 256 , 0 , 1 , 41 }, // Measure: 17, Beat: 1: Sixteenth: 1
    { 256 , 0 , 2 , 118 },
    { 256 , 1 , 1 , 89 },
    { 256 , 1 , 2 , 118 },
    { 256 , 2 , 1 , 65 },
    { 257 , 1 , 2 , 0 }, // Measure: 17, Beat: 1: Sixteenth: 2
    { 258 , 0 , 1 , 53 }, // Measure: 17, Beat: 1: Sixteenth: 3
    { 258 , 1 , 1 , 84 },
    { 258 , 1 , 2 , 118 },
    { 259 , 1 , 2 , 0 }, // Measure: 17, Beat: 1: Sixteenth: 4
    { 260 , 0 , 1 , 41 }, // Measure: 17, Beat: 2: Sixteenth: 1
    { 260 , 1 , 1 , 89 },
    { 260 , 1 , 2 , 118 },
    { 261 , 1 , 2 , 0 }, // Measure: 17, Beat: 2: Sixteenth: 2
    { 262 , 0 , 1 , 53 }, // Measure: 17, Beat: 2: Sixteenth: 3
    { 262 , 1 , 1 , 84 },
    { 262 , 1 , 2 , 118 },
    { 262 , 2 , 1 , 60 },
    { 263 , 1 , 2 , 0 }, // Measure: 17, Beat: 2: Sixteenth: 4
    { 264 , 0 , 1 , 41 }, // Measure: 17, Beat: 3: Sixteenth: 1
                                                        // Measure: 17, Beat: 3: Sixteenth: 2
    { 266 , 0 , 1 , 53 }, // Measure: 17, Beat: 3: Sixteenth: 3
    { 266 , 1 , 2 , 118 },
    { 267 , 1 , 2 , 0 }, // Measure: 17, Beat: 3: Sixteenth: 4
    { 268 , 0 , 1 , 41 }, // Measure: 17, Beat: 4: Sixteenth: 1
    { 268 , 1 , 1 , 89 },
    { 268 , 1 , 2 , 118 },
    { 268 , 2 , 1 , 65 },
    { 269 , 1 , 2 , 0 }, // Measure: 17, Beat: 4: Sixteenth: 2
    { 270 , 0 , 1 , 53 }, // Measure: 17, Beat: 4: Sixteenth: 3
    { 270 , 1 , 1 , 84 },
    { 270 , 1 , 2 , 118 },
    { 271 , 1 , 2 , 0 }, // Measure: 17, Beat: 4: Sixteenth: 4
    { 272 , 0 , 1 , 39 }, // Measure: 18, Beat: 1: Sixteenth: 1
    { 272 , 1 , 1 , 87 },
    { 272 , 1 , 2 , 118 },
    { 272 , 2 , 1 , 63 },
    { 273 , 1 , 2 , 0 }, // Measure: 18, Beat: 1: Sixteenth: 2
    { 274 , 0 , 1 , 51 }, // Measure: 18, Beat: 1: Sixteenth: 3
    { 274 , 1 , 1 , 82 },
    { 274 , 1 , 2 , 118 },
    { 275 , 1 , 2 , 0 }, // Measure: 18, Beat: 1: Sixteenth: 4
    { 276 , 0 , 1 , 39 }, // Measure: 18, Beat: 2: Sixteenth: 1
    { 276 , 1 , 1 , 87 },
    { 276 , 1 , 2 , 118 },
    { 277 , 1 , 2 , 0 }, // Measure: 18, Beat: 2: Sixteenth: 2
    { 278 , 0 , 1 , 51 }, // Measure: 18, Beat: 2: Sixteenth: 3
    { 278 , 1 , 1 , 82 },
    { 278 , 1 , 2 , 118 },
    { 278 , 2 , 1 , 58 },
    { 279 , 1 , 2 , 0 }, // Measure: 18, Beat: 2: Sixteenth: 4
    { 280 , 0 , 1 , 39 }, // Measure: 18, Beat: 3: Sixteenth: 1
                                                        // Measure: 18, Beat: 3: Sixteenth: 2
    { 282 , 0 , 1 , 51 }, // Measure: 18, Beat: 3: Sixteenth: 3
    { 282 , 1 , 2 , 118 },
    { 283 , 1 , 2 , 0 }, // Measure: 18, Beat: 3: Sixteenth: 4
    { 284 , 0 , 1 , 39 }, // Measure: 18, Beat: 4: Sixteenth: 1
    { 284 , 1 , 1 , 87 },
    { 284 , 1 , 2 , 118 },
    { 284 , 2 , 1 , 63 },
    { 285 , 1 , 2 , 0 }, // Measure: 18, Beat: 4: Sixteenth: 2
    { 286 , 0 , 1 , 51 }, // Measure: 18, Beat: 4: Sixteenth: 3
    { 286 , 1 , 1 , 82 },
    { 286 , 1 , 2 , 118 },
    { 287 , 1 , 2 , 0 }, // Measure: 18, Beat: 4: Sixteenth: 4
    { 288 , 0 , 1 , 37 }, // Measure: 19, Beat: 1: Sixteenth: 1
    { 288 , 1 , 1 , 85 },
    { 288 , 1 , 2 , 118 },
    { 288 , 2 , 1 , 61 },
    { 289 , 1 , 2 , 0 }, // Measure: 19, Beat: 1: Sixteenth: 2
    { 290 , 0 , 1 , 49 }, // Measure: 19, Beat: 1: Sixteenth: 3
    { 290 , 1 , 1 , 80 },
    { 290 , 1 , 2 , 118 },
    { 291 , 1 , 2 , 0 }, // Measure: 19, Beat: 1: Sixteenth: 4
    { 292 , 0 , 1 , 37 }, // Measure: 19, Beat: 2: Sixteenth: 1
    { 292 , 1 , 1 , 85 },
    { 292 , 1 , 2 , 118 },
    { 293 , 1 , 2 , 0 }, // Measure: 19, Beat: 2: Sixteenth: 2
    { 294 , 0 , 1 , 49 }, // Measure: 19, Beat: 2: Sixteenth: 3
    { 294 , 1 , 1 , 80 },
    { 294 , 1 , 2 , 118 },
    { 294 , 2 , 1 , 56 },
    { 295 , 1 , 2 , 0 }, // Measure: 19, Beat: 2: Sixteenth: 4
    { 296 , 0 , 1 , 37 }, // Measure: 19, Beat: 3: Sixteenth: 1
                                                        // Measure: 19, Beat: 3: Sixteenth: 2
    { 298 , 0 , 1 , 49 }, // Measure: 19, Beat: 3: Sixteenth: 3
    { 298 , 1 , 2 , 118 },
    { 299 , 1 , 2 , 0 }, // Measure: 19, Beat: 3: Sixteenth: 4
    { 300 , 0 , 1 , 37 }, // Measure: 19, Beat: 4: Sixteenth: 1
    { 300 , 1 , 1 , 85 },
    { 300 , 1 , 2 , 118 },
    { 300 , 2 , 1 , 61 },
    { 301 , 1 , 2 , 0 }, // Measure: 19, Beat: 4: Sixteenth: 2
    { 302 , 0 , 1 , 49 }, // Measure: 19, Beat: 4: Sixteenth: 3
    { 302 , 1 , 1 , 80 },
    { 302 , 1 , 2 , 118 },
    { 303 , 1 , 2 , 0 }, // Measure: 19, Beat: 4: Sixteenth: 4
    { 304 , 0 , 1 , 36 }, // Measure: 20, Beat: 1: Sixteenth: 1
    { 304 , 1 , 1 , 84 },
    { 304 , 1 , 2 , 118 },
    { 304 , 2 , 1 , 60 },
    { 305 , 1 , 2 , 0 }, // Measure: 20, Beat: 1: Sixteenth: 2
    { 306 , 0 , 1 , 48 }, // Measure: 20, Beat: 1: Sixteenth: 3
    { 306 , 1 , 1 , 79 },
    { 306 , 1 , 2 , 118 },
    { 307 , 1 , 2 , 0 }, // Measure: 20, Beat: 1: Sixteenth: 4
    { 308 , 0 , 1 , 36 }, // Measure: 20, Beat: 2: Sixteenth: 1
    { 308 , 1 , 1 , 84 },
    { 308 , 1 , 2 , 118 },
    { 309 , 1 , 2 , 0 }, // Measure: 20, Beat: 2: Sixteenth: 2
    { 310 , 0 , 1 , 48 }, // Measure: 20, Beat: 2: Sixteenth: 3
    { 310 , 1 , 1 , 79 },
    { 310 , 1 , 2 , 118 },
    { 311 , 1 , 2 , 0 }, // Measure: 20, Beat: 2: Sixteenth: 4
    { 311 , 2 , 2 , 0 },
    { 312 , 0 , 1 , 39 }, // Measure: 20, Beat: 3: Sixteenth: 1
                                                        // Measure: 20, Beat: 3: Sixteenth: 2
    { 314 , 0 , 1 , 51 }, // Measure: 20, Beat: 3: Sixteenth: 3
    { 314 , 1 , 2 , 118 },
    { 314 , 2 , 1 , 55 },
    { 314 , 2 , 2 , 115 },
    { 315 , 1 , 1 , 83 }, // Measure: 20, Beat: 3: Sixteenth: 4
    { 315 , 1 , 2 , 115 },
    { 315 , 2 , 1 , 59 },
    { 316 , 0 , 1 , 40 }, // Measure: 20, Beat: 4: Sixteenth: 1
    { 316 , 1 , 1 , 84 },
    { 316 , 1 , 2 , 118 },
    { 316 , 2 , 1 , 60 },
    { 317 , 1 , 2 , 0 }, // Measure: 20, Beat: 4: Sixteenth: 2
    { 317 , 2 , 2 , 0 },
    { 318 , 0 , 1 , 52 }, // Measure: 20, Beat: 4: Sixteenth: 3
    { 318 , 1 , 1 , 79 },
    { 318 , 1 , 2 , 118 },
    { 318 , 2 , 1 , 55 },
    { 318 , 2 , 2 , 115 },
    { 319 , 1 , 2 , 0 }, // Measure: 20, Beat: 4: Sixteenth: 4
    { 319 , 2 , 2 , 0 },
    { 320 , 0 , 2 , 0 }, // Measure: 21, Beat: 1: Sixteenth: 1
    { 0, 0, 4, 0 }
};
# 12 "Source/main/main.c" 2
# 1 "./Source/dac\\effect.h" 1


// Jump sound effect
DacNoteEvent Jump_Effect[] = {
    { 0, 2, 3, 8 },
    { 0, 2, 2, 127 },
    { 0, 2, 1, 75 }, // D#5
    { 1, 2, 1, 79 }, // G5
    { 2, 2, 1, 83 }, // B5
    { 3, 2, 2, 0 },
    { 0, 0, 4, 0 }
};

// Death sound effect
DacNoteEvent Dead_Effect[] = {
    { 0, 2, 3, 50 },
    { 0, 2, 2, 127 },
    { 0, 2, 1, 79 }, // G5
    { 1, 2, 1, 75 }, // D#5
    { 2, 2, 1, 70 }, // A#4
    { 3, 2, 1, 67 }, // G4
    { 4, 2, 3, 15 },
    { 4, 2, 1, 63 }, // D#4
    { 5, 2, 1, 57 }, // A3
    { 6, 2, 2, 70 },
    { 7, 2, 1, 51 }, // D#3
    { 9, 2, 2, 0 },
    { 0, 0, 4, 0 }
};

// Bonus jingle
DacNoteEvent Bonus_Effect[] = {
    { 0, 2, 3, 12 },
    { 0, 2, 2, 127 },
    { 0, 2, 1, 79 }, // G5
    { 1, 2, 1, 83 }, // B5
    { 2, 2, 1, 86 }, // D6
    { 3, 2, 1, 90 }, // F#6
    { 4, 2, 1, 86 }, // D6
    { 5, 2, 1, 90 }, // F#6
    { 6, 2, 1, 95 }, // B6
    { 7, 2, 3, 25 },
    { 7, 2, 1, 98 }, // D7
    { 9, 2, 2, 0 },
    { 0, 0, 4, 0 }
};
# 13 "Source/main/main.c" 2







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



// Random value helper
uint16_t Random() {
    // Number of LFSR taps


    // LFSR taps
    int taps[4] = { 10, 12, 13, 15 };

    static uint16_t seed = 0x0112;

    int in = 0;
    int i;
    for(i = 0; i < 4; i++) {
        in ^= (seed >> taps[i]) & 0x1;
    }

    seed = (seed << 1) | in;
    return seed;
}

// Linear mapping helper
float Map(float inmin, float inmax, float outmin, float outmax, float val) {
    return (val - inmin) * (outmax - outmin) / (inmax - inmin) + outmin;
}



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
            { 0, 6, 3, 3 },
            { 0, 6, 3, 3 }
        },
        .bounds = { 3 * 8, 2 * 8 }
    },

    [DINOSAUR_RUNNING] = {
        .sprites = {
            { 3, 6, 3, 3 },
            { 6, 6, 3, 3 }
        },
        .bounds = { 3 * 8, 2 * 8 }
    },

    [DINOSAUR_CROUCHING] = {
        .sprites = {
            { 12, 6, 4, 2 },
            { 12, 8, 4, 2 }
        },
        .bounds = { 3 * 8, 1 * 8 }
    },

    [DINOSAUR_DEAD] = {
        .sprites = {
            { 9, 6, 3, 3 },
            { 9, 6, 3, 3 }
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
            { 22, 6, 2, 4 },
            { 22, 6, 2, 4 }
        },
        .bounds = { 1 * 8, 3 * 8 }
    },

    [OBSTACLE_CACTUS_1] = {
        .sprites = {
            { 24, 6, 2, 4 },
            { 24, 6, 2, 4 }
        },
        .bounds = { 1 * 8, 3 * 8 }
    },

    [OBSTACLE_BIRD] = {
        .sprites = {
            { 16, 6, 3, 3 },
            { 19, 6, 3, 3 }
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



// Popup duration


// Popup height


// Current popup priority
volatile int PopupPrio;

// Popup timer
static uint32_t PopupTimer;

// Shows popup, higher prio doesn't get overridden
void ShowPopup(uint32_t time, int prio, const char* fmt, ...) {
    if(prio < PopupPrio) return;
    PopupPrio = prio;

    va_list args;
    __builtin_va_start(args, fmt);

    vLcdPrintf(0, 64, 0xFD20, 0xFFFF, fmt, args);
    PopupTimer = time;

    __builtin_va_end(args);
}

// Clears popup
void ClearPopup() {
    LcdPrintf(0, 64, 0xFFFF, 0xFFFF, "");
    PopupPrio = 0;
}

// Input hooks
volatile int StartButtonPoll; // INT0
volatile int PauseButtonPoll; // KEY1
volatile int JumpButtonPoll; // KEY2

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


// Some game variables updated by the ADC have to be defined here

// Game ground speed
volatile int GroundSpeed;

// Minimum ground speed


// Maximum ground speed


// Dinosaur jump velocity
volatile int JumpVelocity;

// Minimum dinosaur jump velocity


// Maximum dinosaur jump velocity


// Dinosaur gravity
volatile int Gravity;

// Minimum gravity


// Maximum gravity


// Timer 0 callback: handles ADC conversions
void TimerCallback0(void) {
    AdcStartConversion();

    // Read previous result
    GroundSpeed = Map(
        0, 4096,
        1, 5,
        AdcResult
    );
    JumpVelocity = Map(
        0, 4096,
        5, 10,
        AdcResult
    );
    Gravity = Map(
        0, 4096,
        5, 1,
        AdcResult
    );
}

// Global clock value (in ms)
uint32_t ClockTime;

// Timeout flag
volatile int TimeOut;

// Game time (in ms)


// Clock tick


// Timer 2 callback: handles timeout
void TimerCallback2(void) {
    if(GameState != GAME_RUN || TimeOut) return;

    // Count down
    if(ClockTime == 0) TimeOut = 1;
    else ClockTime -= 100 // enough to count seconds;
}

// Cooldown for extra time button


// Total extra time added during session
static uint32_t ExtraTime = 0;

// Crude debouncing via cooldown for extra time button
static uint32_t ExtraTimeTimer = 0;

// Extra time button callback: adds extra time
void TouchExtratimeCallback(void) {
    if(GameState != GAME_RUN || TimeOut) return;
    if(ExtraTimeTimer != 0) return;

    ExtraTimeTimer = 50;
    ClockTime += (10 * 1000);
    ExtraTime += (10 * 1000);
    ShowPopup(20, 1,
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



// Current game tick
volatile int GameTick;

// Game score
volatile static int GameScore = 0;

// Record of game score
volatile static int GameScoreRecord = 0;

// Game score multiplier
volatile static int GameMultiplier = 1;

// Maximum game score multiplier




// Flag for GameReady() and GameStats(), signals screen was drawn
volatile int FixedScreenDrawn;

// Ready state handler
void GameReady() {
    LcdPrintf(0, 320 - 16, 0x0000, 0xFFFF, "Gioco pronto");

    if(FixedScreenDrawn) return;
    FixedScreenDrawn = 1;

 // Play theme song
 DacSetSequence(Monty_On_The_Run);

    // Draw title screen
    LcdClear(0xFFFF);

    LcdPrintf(0, 64, 0xF800, 0xFFFF, "    Dino e gli pterodattili   ");
    LcdRectangle(16, 48, 240 - 32, 96, 0x0000, 0xFFFF);

    // Draw dinosaur
    LcdPutSprite(
        0, 6, 3, 3,
        45, 114,
        0x0000, 0xFFFF
    );

    // Draw pterodactyl
    LcdPutSprite(
        16, 6, 3, 3,
        240 - 75, 90,
        0x0000, 0xFFFF
    );

    LcdPrintf(0, 192, 0x0000, 0xFFFF, "   - INT0 - Inizia gioco");
    LcdPrintf(0, 192 + 16, 0x0000, 0xFFFF, "   - KEY2 - Salta");
    LcdPrintf(0, 192 + 32, 0x0000, 0xFFFF, "   - KEY1 - Pausa");
}

// Our friendly dinosaur
Dinosaur Dino;

// Dino's horizontal position


// Number of obstacles


// Minimum ticks between obstacles


// Chance of obstacle at tick (%)


// Minimum bird height


// Maximum bird height


// Time to mourn when Dino dies


// The obstacles Dino has to face
Obstacle Obstacles[8];

// Ground vertical position (from MIN_Y)


// Dinosaur max height


// Minimum / maximum speed



// Death messages
// "                              "




// Bird message


// Base points given by cactus


// Base points given by bird, 10 to adhere to given specs
// Note: the game is a lot more fun if birds give bonus points
// (as they require more skilled, high jumps)


// Minimum ticks between special events


// Length of special event


// Special event chance at tick (%)


// Draws the game UI
void GameRunUI() {
    uint32_t speed = Map(
        0, 4096,
        25, 180,
        AdcResult
    );

    if(Dino.state == DINOSAUR_DEAD) {
        LcdPrintf(0, 0, 0x0000, 0xFFFF,
            "Stecchito...\tPunti: %d\t",
            GameScore
        );
    }
    else if(speed > 180 - 10) {
        LcdPrintf(0, 0, 0x0000, 0xFFFF,
            "Troppo forte!\tPunti: %d\t",
            GameScore
        );
    } else if (speed < 25 + 10) {
        LcdPrintf(0, 0, 0x0000, 0xFFFF,
            "Tartaruga...\tPunti: %d\t",
            GameScore
        );
    } else {
        LcdPrintf(0, 0, 0x0000, 0xFFFF,
            "%d km/h\t\tPunti: %d\t",
            speed,
            GameScore
        );
    }

    LcdPrintf(0, 16, 0x0000, 0xFFFF,
        "Tempo: %d.%d s\tMulti: %dx",
        ClockTime / 1000,
        (ClockTime % 1000) / 100,
        GameMultiplier
    );
# 583 "Source/main/main.c"
    // Touch panel buttons
    TouchButton(
        8, 236,
        104, 64,
        "Tempo Extra",
        0x0000, 0xFFFF,
        TouchExtratimeCallback
    );
    TouchButton(
        128, 236,
        104, 64,
        "Statistiche",
        0x0000, 0xFFFF,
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
# 640 "Source/main/main.c"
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
    position.y = 320 - position.y;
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
    SPECIAL_NONE // doubles as count
} SpecialEventType;

// Current special event
SpecialEventType CurrentSpecial = SPECIAL_NONE;

// Gets special event display string
const char* SpecialString(SpecialEventType event) {
    switch(event) {
        case SPECIAL_CENTER: return "CENTRO";
        case SPECIAL_UP: return "SU";
        case SPECIAL_DOWN: return "GIU";
        case SPECIAL_LEFT: return "SINISTRA";
        case SPECIAL_RIGHT: return "DESTRA";
        default: return "";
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
    LcdClear(0xFFFF);
    ClearPopup();

    // Set Dino to idle
    Dino.state = 0, 6, 3, 3;
    GameRunInput.jumped = 0;

    // Deactivate all obstacles
    int i;
    for(i = 0; i < 8; i++) {
        Obstacles[i].active = 0;
        Obstacles[i].scored = 0;
    }

    // Reset clock
    ClockTime = (10 * 1000);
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
 DeadTimer = 60;
 DeathCause = cause;
 Dino.state = DINOSAUR_DEAD;

 DacSequenceStop();
 DacSoundEffect(Dead_Effect);
}

// Run state handler
void GameRun() {
    LcdPrintf(0, 320 - 16, 0x0000, 0xFFFF, "Gioco in esecuzione");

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
    && (GameTick % 50 == 0)
    && (Random() % 100 <= 25)) {
        // Got a new special event
        CurrentSpecial = Random() % SPECIAL_NONE;
        specialTimer = 50;

        // Show popup
        ShowPopup(50, 2, "Premi il joystick %s!", SpecialString(CurrentSpecial));
    }
    if(CurrentSpecial != SPECIAL_NONE) {
        // Check special
        int ret = SpecialDone(CurrentSpecial);
        switch(ret) {
            case 1:
    DacSoundEffect(Bonus_Effect);

                GameMultiplier++;
                if(GameMultiplier > 3) GameMultiplier = 3;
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
  KillDinosaur("    Hai esaurito il tempo!    ");
    }

    // If dead, show death screen
    if(Dino.state == DINOSAUR_DEAD) {
        LcdPutSprite(
            9, 6, 3, 3,
            Dino.position.x,
            320 - Dino.position.y,
            0x0000, 0xFFFF
        );

        // Show death cause
        LcdPrintf(0, 64, 0xF800, 0xFFFF,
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

            Dino.position.y = 120;
            Dino.position.x = 40;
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
        if(Dino.position.y <= 120) {
            Dino.position.y = 120;
            Dino.verticalVelocity = 0;
            Dino.airborneState = 2;
        }

        // Sky collision
        if(Dino.position.y >= 120 + 120) {
            Dino.position.y = 120 + 120;
        }
    }

    // Update obstacles
    {
        static int lastUpdate = 0;
        if(lastUpdate > 0) lastUpdate--;

        int i;
        for(i = 0; i < 8; i++) {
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
                DebugCollider(PositionOnGround(ob->position), data->bounds, 0xF800);
                PutSpriteClearing(
                    sprite, PositionOnGround(ob->position),
                    ob->oldSprite, PositionOnGround(ob->oldPosition),
                    0x0000, 0xFFFF
                );

                // Do collision
                if(Collided(
                    Dino.position, DinosaurDataTable[Dino.state].bounds,
                    ob->position, data->bounds
                )) {
                    // Dino is dead by obstacle
                    KillDinosaur(ob->type == OBSTACLE_BIRD ?
                        "Hai colpito uno pterodattilo! " : " Ti sei punto con un cactus!  ");
                }

                // After jump
                if(!ob->scored
                && ob->position.x + ObstacleDataTable[ob->type].bounds.x < Dino.position.x
                && ob->position.y < Dino.position.y) {
                    // Add score
                    GameScore += GameMultiplier
                        * (ob->type == OBSTACLE_BIRD ? 10 : 10);

                    ob->scored = 1;

                    if(ob->type == OBSTACLE_BIRD)
                        ShowPopup(20, 1, "     Bonus pterodattilo!      ");
                }

                // Update last frame state
                ob->oldPosition = ob->position;
                ob->oldSprite = sprite;
            } else {
                // Chance to spawn
                if(lastUpdate != 0) continue;
                if(Random() % 100 >= 50) continue;

                lastUpdate = 50;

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
                    Random() % (50 - 0) + 0;

                ob->position.x = 240;
                ob->position.y = 120 + dy;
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
        DebugCollider(PositionOnGround(Dino.position), data->bounds, 0x001F);
        PutSpriteClearing(
            sprite, PositionOnGround(Dino.position),
            Dino.oldSprite, PositionOnGround(Dino.oldPosition),
            0x0000, 0xFFFF
        );

        // Update last frame state
        Dino.oldPosition = Dino.position;
        Dino.oldSprite = sprite;
    }

    // Draw ground
    {
        // Get sprite
        Sprite ground = { 0, 9, 12, 1 };

        // Ground scroll offset
        int tileWidth = ground.w * 8;
        static int groundDx = 0;
        groundDx = (groundDx - GroundSpeed) % tileWidth;

        int i;
        for(i = 0; i <= 240 / tileWidth + 1; i++) {
            LcdPutSprite(
                ground.u, ground.v, ground.w, ground.h,
                i * tileWidth + groundDx,
                320 - 120 + 3 * 8,
                0x0000, 0xFFFF
            );
        }
    }
}

// Pause state handler
void GamePause() {
    LcdPrintf(0, 320 - 16, 0x0000, 0xFFFF, "Gioco in pausa");
}

// Statistic screen handler
void GameStats() {
    LcdPrintf(0, 320 - 16, 0x0000, 0xFFFF, "Schermata statistiche");

    if(FixedScreenDrawn) return;
    FixedScreenDrawn = 1;

 // Play results theme
 DacSetSequence(Commando_High_Score);

    // Draw stats screen
    LcdClear(0xFFFF);

    LcdPrintf(0, 64, 0xF800, 0xFFFF, "          Statistiche         ");
    LcdPrintf(16 + 8, 64 + 32, 0x0000, 0xFFFF, "Record: %d", GameScoreRecord);
    LcdPrintf(16 + 8, 64 + 48, 0x0000, 0xFFFF, "Tempo extra: %d.%d",
        ExtraTime / 1000,
        (ExtraTime % 1000) / 100
    );
    LcdRectangle(16, 48, 240 - 32, 128, 0x0000, 0xFFFF);


    LcdPrintf(0, 192, 0x0000, 0xFFFF, "   - INT0 - Riprendi");
    LcdPrintf(0, 192 + 16, 0x0000, 0xFFFF, "   - KEY2 - Salta");
    LcdPrintf(0, 192 + 32, 0x0000, 0xFFFF, "   - KEY1 - Pausa");
}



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
    SystemInit(); // System initialization
    LedInit(); // Led initialization
    ButtonInit(); // Button initialization
    JoystickInit(); // Joystick initialization
    RitInit(10); // Repetitive timer initialization
    RitEnable();
    LcdInit(); // LCD initialization
    AdcInit(); // ADC initialization
    TouchInit(); // Touch panel initialization
    DacInit(); // DAC initialization

    // Setup LCD and touch panel
    LcdClear(0xFFFF);
    TouchCalibrate();
    LcdClear(0xFFFF);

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
        16 // 16 ms per frame (approx. 60 FPS) * 1000,
        TIMER_REPEAT,
        TimerCallback1
    );
    TimerEnable(1);

    // Setup timer 2
    TimerInit(
        2,
        100 // enough to count seconds * 1000,
        TIMER_REPEAT,
        TimerCallback2
    );
    TimerEnable(2);

 // Setup timer 3 for DAC audio
 TimerInit(
  3,
  (1000 * 1000) / 22050 // not CD quality but low enough to keep the game code running,
  TIMER_REPEAT,
  DacSequenceCallback
 );
    TimerEnable(3);

    // Setup button callbacks
    RitSetInputCallback(StartButtonCallback, BUTTON_INT0, INPUT_PRESS);
    RitSetInputCallback(PauseButtonCallback, BUTTON_KEY1, INPUT_PRESS);
    RitSetInputCallback(JumpButtonCallback, BUTTON_KEY2, INPUT_PRESS);

    // Setup joystick press
    RitSetInputCallback(CallbackCenter, JOYSTICK_SELECT, INPUT_PRESS);
    RitSetInputCallback(CallbackUp, JOYSTICK_UP, INPUT_PRESS);
    RitSetInputCallback(CallbackDown, JOYSTICK_DOWN, INPUT_PRESS);
    RitSetInputCallback(CallbackLeft, JOYSTICK_LEFT, INPUT_PRESS);
    RitSetInputCallback(CallbackRight, JOYSTICK_RIGHT, INPUT_PRESS);

    // Setup joystick release
    RitSetInputCallback(CallbackCenterRelease, JOYSTICK_SELECT, INPUT_RELEASE);
    RitSetInputCallback(CallbackUpRelease, JOYSTICK_UP, INPUT_RELEASE);
    RitSetInputCallback(CallbackDownRelease, JOYSTICK_DOWN, INPUT_RELEASE);
    RitSetInputCallback(CallbackLeftRelease, JOYSTICK_LEFT, INPUT_RELEASE);
    RitSetInputCallback(CallbackRightRelease, JOYSTICK_RIGHT, INPUT_RELEASE);

    // First reset, just to be safe
    GameResetCall();

    // Set power-down mode
    ((LPC_SC_TypeDef *) ((0x40080000UL) + 0x7C000) )->PCON |= 0x1;
    ((LPC_SC_TypeDef *) ((0x40080000UL) + 0x7C000) )->PCON &= ~(0x2);

    // Enter game loop
    while (1) {
            // Wait for tick ready flag
            while(!GameTickReady) __asm("wfi");
            GameTickReady = 0;

            // Poll jump button
            if(JumpButtonPoll) GameRunInput.jumped = 1;
            else GameRunInput.jumped = 0;
            JumpButtonPoll = 0;

            // Poll start button
            if(StartButtonPoll
            && (GameState == GAME_READY || GameState == GAME_STATISTIC)) {
                GameState = GAME_RUN;
                LcdClear(0xFFFF);
            }
            StartButtonPoll = 0;

            // Poll pause button
            if(PauseButtonPoll && GameState != GAME_READY) {
                    if(GameState == GAME_RUN) GameState = GAME_PAUSE;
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
                    case GAME_READY: GameReady(); break;
                    case GAME_RUN: GameRun(); break;
                    case GAME_PAUSE: GamePause(); break;
                    case GAME_STATISTIC: GameStats(); break;

                    default: break;
            }
    }
}
