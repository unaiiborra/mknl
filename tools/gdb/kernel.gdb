set pagination off
set confirm off
set print pretty on

target remote :1234
add-symbol-file build/aarch64/kernel/smk_kernel.elf
layout split
