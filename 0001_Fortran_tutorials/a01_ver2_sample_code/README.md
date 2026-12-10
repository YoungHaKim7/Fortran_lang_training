# `CMakeLists.txt`

```cmake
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
```

# justfile

```justfile
# Detect OS
os := `uname`

# project name
project_name := `basename "$(pwd)"`
full_project_name := `pwd`

# gfortran
gfortran_which := `which gfortran`
git_which := `which git`
cmake := `which cmake`

# cmake settings(4.0)
cmake_which := if os == "Linux" { \
    cmake \
  } else if os == "Darwin" { \
    "/opt/homebrew/bin/cmake"
  } else { \
    cmake \
  }

# ar settings: Apple ld only links 8-byte aligned archives, which GNU ar
# (Homebrew binutils) does not create, so use Apple's ar/ranlib on macOS
ar_flags := if os == "Darwin" { \
    "-DCMAKE_AR=/usr/bin/ar -DCMAKE_RANLIB=/usr/bin/ranlib" \
  } else { \
    "" \
  }

# Source and target directories
src_dir := "src"
target_dir := "target"


# Files
source := src_dir+"/main.f90"
target := target_dir+"/"+project_name

# --------------------------------------------------
# Build
# --------------------------------------------------
build:
    rm -rf {{target_dir}}
    mkdir -p {{target_dir}}

    {{gfortran_which}} \
        {{source}} \
        -o {{target}}

# --------------------------------------------------
# Run
# --------------------------------------------------
r: build
    ./{{target}}

# --------------------------------------------------
# Clean
# --------------------------------------------------
clean:
    rm -rf {{target_dir}} *.dat 

# --------------------------------------------------
# fmt
# --------------------------------------------------
fmt:
    lfortran fmt --spaces 4 src/main.f90 > test.f90 && mv test.f90 src/main.f90

# cmake compile(LinuxOS / macOS)
cr:
	rm -rf {{target_dir}}
	{{cmake_which}} -S . -B {{target_dir}} -G Ninja \
		-D CMAKE_BUILD_TYPE=Debug \
		-D CMAKE_Fortran_COMPILER={{gfortran_which}} \
		-DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
		{{ar_flags}}
	{{cmake_which}} --build {{target_dir}}
	./{{target_dir}}/{{project_name}}

# cmake compile(RelWithDebInfo / LinuxOS / macOS)
cr2:
	rm -rf {{target_dir}}
	{{cmake_which}} -S . -B {{target_dir}} -G Ninja \
		-D CMAKE_BUILD_TYPE=RelWithDebInfo \
		-D CMAKE_Fortran_COMPILER={{gfortran_which}} \
		-DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
		{{ar_flags}}
	{{cmake_which}} --build {{target_dir}}
	./{{target_dir}}/{{project_name}}

# cmake compile(Release / LinuxOS / macOS)
cr3:
	rm -rf {{target_dir}}
	{{cmake_which}} -S . -B {{target_dir}} -G Ninja \
		-D CMAKE_BUILD_TYPE=Release \
		-D CMAKE_Fortran_COMPILER={{gfortran_which}} \
		-DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
		{{ar_flags}}
	{{cmake_which}} --build {{target_dir}}
	./{{target_dir}}/{{project_name}}
```
