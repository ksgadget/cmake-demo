@echo off
@rem "Test Program"
@rem "Check if the correct message is displayed or not"
set MESSAGE=%1
if "%MESSAGE%"=="" (
    set MESSAGE="Hello CMake"
)
echo "Checking %MESSAGE% with %BUILD_TYPE% mode"
echo ".\artifact\cmake-demo.exe"
.\artifact\cmake-demo.exe | find %MESSAGE% > nul
if %errorlevel%==0 (
	echo %MESSAGE% is found. Test succeeded.
) else (
	echo %MESSAGE% is not found. Test failed.
)
