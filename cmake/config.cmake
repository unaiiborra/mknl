include_guard(GLOBAL)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT DEFINED SMK_SOURCE_ROOT)
    set(SMK_SOURCE_ROOT "${CMAKE_CURRENT_LIST_DIR}/..")
endif()

if(NOT DEFINED SMK_IS_BAREMETAL)
    set(SMK_IS_BAREMETAL ON)
endif()

# Defines
add_library(smk_defines INTERFACE)
target_compile_definitions(smk_defines INTERFACE
    $<$<NOT:$<BOOL:${SMK_DEBUG}>>:NDEBUG=1>
    $<$<BOOL:${SMK_DEBUG}>:DEBUG=1>
)

# C11 standard (no GNU extensions)
add_library(smk_c_standard INTERFACE)
target_compile_features(smk_c_standard INTERFACE c_std_11)
target_compile_options(smk_c_standard INTERFACE
        -std=c11
)

# Optimizations
add_library(smk_optimizations INTERFACE)
target_compile_options(smk_optimizations INTERFACE
        $<$<NOT:$<BOOL:${SMK_DEBUG}>>:-O2>
        $<$<BOOL:${SMK_DEBUG}>:-O0>
        $<$<BOOL:${SMK_DEBUG}>:-g3>
        $<$<BOOL:${SMK_DEBUG}>:-gdwarf-4>
)

# Warnings
add_library(smk_warnings INTERFACE)
target_compile_options(smk_warnings INTERFACE
        -Wall
        -Wextra
        -Werror
        -Wpedantic
        -Wconversion
        -Wshadow
        -Wstrict-prototypes
)

# Runtime (conditional on target architecture)
add_library(smk_runtime INTERFACE)
target_compile_options(smk_runtime INTERFACE
        $<$<BOOL:${SMK_IS_BAREMETAL}>:-ffreestanding>
        $<$<BOOL:${SMK_IS_BAREMETAL}>:-fno-builtin>
        $<$<BOOL:${SMK_IS_BAREMETAL}>:-fno-exceptions>
        $<$<BOOL:${SMK_IS_BAREMETAL}>:-fno-common>
)

# Linker sections
add_library(smk_sections INTERFACE)
target_compile_options(smk_sections INTERFACE
        -ffunction-sections
        -fdata-sections
)

# Deterministic object output
add_library(smk_deterministic_build INTERFACE)
target_compile_options(smk_deterministic_build INTERFACE
        -fdebug-prefix-map=${SMK_SOURCE_ROOT}=.
        -ffunction-sections
        -fdata-sections
)

# Common configuration for the kernel code
add_library(smk_kernel_config INTERFACE)
target_link_libraries(smk_kernel_config INTERFACE
        smk_defines
        smk_c_standard
        smk_optimizations
        smk_warnings
        smk_runtime
        smk_sections
        smk_deterministic_build
)
