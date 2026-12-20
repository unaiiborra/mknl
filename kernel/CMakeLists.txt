include("${CMAKE_CURRENT_SOURCE_DIR}/../cmake/config.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/../cmake/functions.cmake")

add_subdirectory(core)
add_subdirectory(arch)

# Final executable
add_executable(smk_kernel)
set_target_properties(smk_kernel PROPERTIES SUFFIX ".elf")

target_link_libraries(smk_kernel
 PRIVATE	smk_kernel_config
 PRIVATE    smk_arch
 PRIVATE    smk_core
)

# Final elf link options according to the target architecture
target_link_options(smk_kernel PRIVATE
    -Wl,--gc-sections
    $<$<BOOL:${SMK_IS_BAREMETAL}>:-nostdlib>
    $<$<BOOL:${SMK_IS_BAREMETAL}>:-T${CMAKE_SOURCE_DIR}/linker.ld>
    $<$<BOOL:${SMK_IS_BAREMETAL}>:-Wl,-Map=${CMAKE_BINARY_DIR}/firmware.map>
)

# Linker definitions
smk_add_link_defs(smk_kernel
    L_KERNEL_BASE=0x40080000
    L_EL2_STACK_SIZE=0x4000
    L_EL1_STACK_SIZE=0x4000
)
