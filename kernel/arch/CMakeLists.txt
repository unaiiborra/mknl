include("${CMAKE_CURRENT_SOURCE_DIR}/../../cmake/config.cmake")

add_library(smk_arch OBJECT)

# The corresponding architecture CMakeLists.txt
#  will append the sources to smk_arch
add_subdirectory("${SMK_ARCH}")
