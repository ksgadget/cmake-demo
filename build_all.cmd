if "%1%"=="" (
    if "%BUILD_TYPE%"=="" (
        set BUILD_TYPE=Release
    )
) else (
    set BUILD_TYPE=%1%
)
@if exist build (
    @rd /s /q build
)
@mkdir build
echo Bulid_Type %BUILD_TYPE%
cmake -S . -B build 2>&1 | tee cmake-demo_cmake.log
cmake --build build --config %BUILD_TYPE% 2>&1 | tee cmake-demo_cmake_build.log

mkdir artifact
copy build\cmake-demo\%BUILD_TYPE%\cmake-demo.exe artifact