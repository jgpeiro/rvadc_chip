# Firmware: convert forever, publish each 8-bit result on GPIO.
# Uses only x1..x15 (RV32E register subset).
    .section .text
    .globl _start
_start:
    lui   x1, 0x20000        # x1 = ADC base 0x2000_0000
    lui   x2, 0x10000        # x2 = GPIO base 0x1000_0000
    li    x5, 1
loop:
    sw    x5, 0(x1)          # ADC_CTRL.start = 1
wait:
    lw    x3, 0(x1)          # ADC_CTRL: {done, busy}
    andi  x3, x3, 2
    beqz  x3, wait
    lw    x4, 4(x1)          # ADC_DATA
    sw    x4, 0(x2)          # GPIO_OUT = result
    j     loop
