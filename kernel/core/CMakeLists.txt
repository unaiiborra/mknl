include("${CMAKE_CURRENT_SOURCE_DIR}/../../cmake/config.cmake")

add_library(smk_core OBJECT)

target_link_libraries(smk_core
 PRIVATE	smk_kernel_config
)

# Includes
target_include_directories(smk_core
 PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/inc"
)

# Sources
target_sources(smk_core
 PRIVATE src/foo.c
)
