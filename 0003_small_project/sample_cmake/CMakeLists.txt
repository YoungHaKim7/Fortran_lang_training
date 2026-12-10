cmake_minimum_required(VERSION 4.0)

project(mandelbrot_fortran
    VERSION 1.0.0
    LANGUAGES Fortran
)

# ==================================================
# Fortran configuration
# ==================================================

set(CMAKE_Fortran_STANDARD 2008)
set(CMAKE_Fortran_STANDARD_REQUIRED ON)
set(CMAKE_Fortran_EXTENSIONS OFF)

# ==================================================
# Fetch external dependency
# ==================================================

include(FetchContent)

FetchContent_Declare(
    fortran_utils
    GIT_REPOSITORY https://github.com/certik/fortran-utils.git
    GIT_TAG master
    GIT_SHALLOW TRUE
    # Only download the sources. The upstream CMakeLists.txt cannot be used
    # as a subproject (it points CMAKE_USER_MAKE_RULES_OVERRIDE at
    # ${CMAKE_SOURCE_DIR}/cmake/UserOverride.cmake), and we compile the few
    # files we need ourselves below. A SOURCE_SUBDIR without a CMakeLists.txt
    # stops FetchContent_MakeAvailable() from calling add_subdirectory().
    SOURCE_SUBDIR sources-only
)

FetchContent_GetProperties(fortran_utils)

if(NOT fortran_utils_POPULATED)
    FetchContent_MakeAvailable(fortran_utils)
endif()

# ==================================================
# Build selected Fortran modules
# ==================================================

add_library(mandelbrot_utils STATIC
    ${fortran_utils_SOURCE_DIR}/src/types.f90
    ${fortran_utils_SOURCE_DIR}/src/constants.f90
    ${fortran_utils_SOURCE_DIR}/src/utils.f90
    ${fortran_utils_SOURCE_DIR}/src/mesh.f90
)

set_target_properties(mandelbrot_utils PROPERTIES
    Fortran_MODULE_DIRECTORY
        "${CMAKE_CURRENT_BINARY_DIR}/fortran_modules"
)

target_include_directories(mandelbrot_utils
    PUBLIC
        "${CMAKE_CURRENT_BINARY_DIR}/fortran_modules"
)

# ==================================================
# Mandelbrot executable
# ==================================================

add_executable(mandelbrot
    src/main.f90
)

target_link_libraries(mandelbrot
    PRIVATE
        mandelbrot_utils
)

# ==================================================
# Build information
# ==================================================

message(STATUS "Fortran compiler: ${CMAKE_Fortran_COMPILER}")
message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "External library: fortran-utils")

