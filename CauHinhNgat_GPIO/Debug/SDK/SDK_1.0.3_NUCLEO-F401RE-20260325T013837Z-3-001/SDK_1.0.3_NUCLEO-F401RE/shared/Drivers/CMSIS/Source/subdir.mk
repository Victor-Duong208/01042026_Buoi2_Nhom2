################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.c 

OBJS += \
./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.o 

C_DEPS += \
./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.d 


# Each subdirectory must supply rules for building sources it contributes
SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.o: C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.c SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DNUCLEO_F401RE -DSTM32 -DSTM32F401RETx -DSTM32F4 -c -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/STM32F401RE_StdPeriph_Driver/inc" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/STM32F401RE_StdPeriph_Driver/src" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/button" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/buzzer" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/led" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/sensor" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/serial" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/ucglib" -I"C:/Users/Vinh/Downloads/SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Utilities" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-SDK-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2d-20260325T013837Z-2d-3-2d-001-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Drivers-2f-CMSIS-2f-Source

clean-SDK-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2d-20260325T013837Z-2d-3-2d-001-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Drivers-2f-CMSIS-2f-Source:
	-$(RM) ./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.cyclo ./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.d ./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.o ./SDK/SDK_1.0.3_NUCLEO-F401RE-20260325T013837Z-3-001/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Source/system_stm32f4xx.su

.PHONY: clean-SDK-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2d-20260325T013837Z-2d-3-2d-001-2f-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Drivers-2f-CMSIS-2f-Source

