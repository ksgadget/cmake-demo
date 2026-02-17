# cmake-demo

Simple CMake project that builds a small C++ executable which prints a message.

> Replace `<OWNER>/<REPO>` in the badge URL after you create the GitHub repository.

![CI](https://github.com/<OWNER>/<REPO>/actions/workflows/ci.yml/badge.svg)

## Build

### Linux / macOS

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
./build/cmake-demo/cmake-demo
```

### Windows (Developer Command Prompt)

```bat
cmake -S . -B build
cmake --build build --config Release
build\cmake-demo\Release\cmake-demo.exe
```

## CI

GitHub Actions workflow is located at:

`./.github/workflows/ci.yml`

It builds on Ubuntu / Windows / macOS and runs the executable to confirm it prints `Hello CMake`.

## Push this repo from GitLab clone to GitHub

1. Create an empty repository on GitHub.
2. In your local clone, change the `origin` remote to GitHub:

```bash
git remote -v
git remote set-url origin https://github.com/<OWNER>/<REPO>.git
git branch -M main
git push -u origin main
```

If you cloned from GitLab using SSH, the GitHub SSH form is:

```bash
git remote set-url origin git@github.com:<OWNER>/<REPO>.git
```
