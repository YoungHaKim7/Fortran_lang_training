#  init
```bash
pixi init my-fortran-project
cd my-fortran-project
pixi add gfortran


# Add `fpm` easier project management, or `lfortran` for interactive/LLVM-based compilation
pixi add fpm
```

- 

```bash
pixi run gfortran hello.f90 -o hello && pixi run ./hello
```

- Project with `fpm`

```bash
pixi run fpm run
```

## automate with `pixi.toml` Tasks

- `pixi.toml`

```toml
[tasks]
build = "gfortran src/main.f90 -o target/app"
start = { cmd ="./target/app", depends-on = ["build"]}
```

- run

```bash
pixi run start
```
`

