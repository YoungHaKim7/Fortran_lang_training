cmake_minimum_required(VERSION 4.0)

# ==================================================
# Fortran configuration
# ==================================================

set(CMAKE_Fortran_STANDARD 2008)
set(CMAKE_Fortran_STANDARD_REQUIRED ON)
set(CMAKE_Fortran_EXTENSIONS OFF)

# ==================================================
# Set the executable file name to the folder name
# ==================================================
get_filename_component(ProjectId ${CMAKE_CURRENT_SOURCE_DIR} NAME)
string(REPLACE " " "_" ProjectId ${ProjectId})
project(${ProjectId}
    VERSION 0.1.0
    LANGUAGES Fortran
)

# ==================================================
# Mandelbrot executable
# ==================================================

add_executable(${ProjectId}
    src/main.f90
)

# ==================================================
# Build information
# ==================================================

message(STATUS "Fortran compiler: ${CMAKE_Fortran_COMPILER}")
message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "External library: fortran-utils")

