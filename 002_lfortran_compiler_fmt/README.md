- https://github.com/lfortran/lfortran

## LFortran Use Guide

- https://docs.lfortran.org/en/usage/

## fmt
- https://fortran-lang.discourse.group/t/feedback-for-lfortran-fmt-to-format-fortran-source-code/281
- https://github.com/lfortran/lfortran

```
$ lfortran fmt --spaces 4 integration_tests/program_01.f90 > test.f90
```

```f90
 lfortran fmt --spaces 4 integration_tests/program_01.f90 
program program_01
integer, parameter :: dp=kind(0.d0)
real :: a
integer :: i
print *, "Normal random numbers:"
do i = 1, 10
    call rand(a)
    print *, a
end do

contains

    subroutine rand(x)
    real, intent(out) :: x
    logical, save :: first=.true.
    real, save :: u(2)
    real :: r2
    if (first) then
        do
            call random_number(u)
            u = ((2)*(u)) - (1)
            r2 = sum((u)**(2))
            if (((r2)<(1)).and.((r2)>(0))) then
                exit
            end if
        end do
        u = (u)*(sqrt(((-(2))*(log(r2)))/(r2)))
        x = u(1)
    else
        x = u(2)
    end if
    first = .not.(first)
    end subroutine rand

end program program_01
```

# Installation

Use Pixi for development on Linux, macOS and Windows.

## Pixi (recommended)

Use [Pixi](https://pixi.sh/) to install the repository's build dependencies and
build LFortran. Install Pixi following its platform instructions, and install
Git. On macOS, install Xcode Command Line Tools (`xcode-select --install`).
On Windows, install Visual Studio's C++ build tools and run Pixi
from an initialized MSVC developer environment (the x64 Native Tools Command
Prompt). Bash is not required: Pixi installs the cross-platform
[`shell`](https://github.com/prefix-dev/shell), which runs the build scripts
natively on every platform. Use Pixi inside WSL for the Unix-only integration
runner.
Pixi supplies the Linux C/C++ compilers, Clang for native LLVM executable
linking, and LLVM's OpenMP runtime (`libomp`), so host Clang is not required.
On macOS, the environment selects the Xcode C/C++ compilers; the C backend
honors this selection for both compilation and linking (see
[Selecting the C Compiler](usage.md#selecting-the-c-compiler)).

```bash
git clone https://github.com/lfortran/lfortran.git
cd lfortran
pixi run -e llvm11 build > build.log 2>&1
pixi run -e llvm11 start --version
```

There is no separate dependency-install or source-generation step:
`pixi run build` installs the environment and invokes the repository's build
scripts. The default native environment is `llvm11`, which matches the reference
test suite. Its executable is `build/llvm11/src/bin/lfortran`; run it through
`pixi run start`, or use `pixi shell -e llvm11` to put it on your `PATH`.
On Windows the executable has the `.exe` extension. The native Windows task
uses Release mode with compiler and runtime stacktraces disabled.

Arguments after `build` are passed to CMake and override the task's defaults.
For example, on Linux or macOS, build Debug with `-O2`:

```bash
pixi run -e llvm11 build -DCMAKE_BUILD_TYPE=Debug '-DCMAKE_CXX_FLAGS_DEBUG=-g -O2' '-DCMAKE_C_FLAGS_DEBUG=-g -O2' > build.log 2>&1
```

After editing sources, rebuild incrementally:

```bash
pixi run -e llvm11 rebuild > build.log 2>&1
```

`rebuild` runs `cmake --build` and recompiles only what changed. `build`
reconfigures CMake, which reruns `build0.sh`: it regenerates `asr.h`, `ast.h`,
the parser and the other generated sources with new timestamps, so almost
everything is recompiled. Use `build` for the first build, for new CMake
options, and after editing a generator input (`src/libasr/ASR.asdl`,
`grammar/AST.asdl`, `src/lfortran/parser/parser.yy`, the `.re` tokenizers,
`src/libasr/wasm_instructions.txt`, the generator scripts or
`src/server/generator/`); `rebuild` would compile stale generated sources.

Use `build-release` and `rebuild-release` to build in Release mode (with LSP
enabled) into a separate `build/<environment>-release` directory and install
into `inst/`:

```bash
pixi run build-release > build-release.log 2>&1
./inst/bin/lfortran --version
pixi run rebuild-release > build-release.log 2>&1
```

Select another environment explicitly to keep multiple configurations:

```bash
pixi run -e llvm22 build
pixi run -e llvm22 start --version
```

Dependencies live in `.pixi/envs/<environment>` and CMake builds in
`build/<environment>`. Configuration names, not just LLVM versions, determine
the directory, so feature combinations using the same LLVM can coexist too.
Build configurations one at a time within a checkout because source generation
is shared; use separate Git worktrees for parallel development.

Run tests from the repository root and inspect the saved logs:

```bash
pixi run -e llvm11 ctest -j8 > unit.log 2>&1
pixi run -e llvm11 tests -j8 > reference.log 2>&1
pixi run -e llvm11 integration_tests -j8 > integration.log 2>&1
pixi run -e llvm11 integration_tests -b gfortran -j8 > gfortran.log 2>&1
```
