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
# Mandelbrot executable
# ==================================================

add_executable(mandelbrot
    src/main.f90
)

# ==================================================
# Build information
# ==================================================

message(STATUS "Fortran compiler: ${CMAKE_Fortran_COMPILER}")
message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "External library: fortran-utils")

