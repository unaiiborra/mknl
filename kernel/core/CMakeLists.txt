include("${CMAKE_CURRENT_SOURCE_DIR}/../../cmake/config.cmake")

add_library(smk_core STATIC)

target_include_directories(smk_core
 PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/inc"
)

target_link_libraries(smk_core
 PRIVATE	smk_kernel_config
)

# Add pure C sources here as they are introduced (no MMIO or ISA headers)
target_sources(smk_core
 PRIVATE src/foo.c
)
