.section .text.boot

.global _start
_start:
        msr daifset, #0xF
        wfi
        bl _start
