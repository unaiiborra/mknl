# Includes
target_include_directories(smk_arch
 PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/inc
)

target_link_libraries(smk_arch
 PRIVATE	smk_kernel_config
)

# Sources
target_sources(smk_arch
    PRIVATE src/boot.S
)
