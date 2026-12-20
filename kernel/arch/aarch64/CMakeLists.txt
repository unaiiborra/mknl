# Includes
target_include_directories(smk_core
 PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/inc
)

# Sources
target_sources(smk_arch
    PRIVATE src/boot.S
)
