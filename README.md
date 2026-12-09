<p align="center">
  <img width="80" alt="fortran" src="https://github.com/user-attachments/assets/766367f2-9838-4979-a6e4-510b3598f382" />  
</p>


<hr />

# link

<hr />

# Fortran_lang_training
https://fortran-lang.org

# playground
- https://play.fortran-lang.org/?code=program%20hello%0A%20%20%21%20This%20is%20a%20comment%20line%3B%20it%20is%20ignored%20by%20the%20compiler%0A%20%20print%20%2A%2C%20%27Hello%2C%20World%21%27%0Aend%20program%20hello

# Install(LinuxOS)
- https://fortran-lang.org/learn/os_setup/install_gfortran/
```
sudo apt install gfortran
```

### macOS
- https://github.com/fxcoudert/gfortran-for-macOS/releases

### macOS (LSP)
- https://formulae.brew.sh/formula/fortls

```bash
brew install fortls
```

### fmt
- https://fortran-lang.discourse.group/t/feedback-for-lfortran-fmt-to-format-fortran-source-code/281
- https://github.com/lfortran/lfortran

```
$ lfortran fmt --spaces 4 integration_tests/program_01.f90 > test.f90
```