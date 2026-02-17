#!/bin/bash
set -e

export EXE_NAME=cmake-demo
export BUILD_LINUX_X64=1

if [ $# = 0 ]; then
    export MESSAGE="Hello CMake"
else
    export MESSAGE=$1
fi

if [ "$BUILD_TYPE" = "" ]; then
    export BUILD_TYPE="Release"
fi

echo "BUILD_TYPE=${BUILD_TYPE}"
if uname | grep -iq linux ; then
    if [ "$BUILD_LINUX_X64" = "1" ] ; then
        export BUILD_DIR=build_linux-x86
        ./artifact/${BUILD_DIR}/${BUILD_TYPE}/${EXE_NAME} | grep "${MESSAGE}"
    fi

    if [ "$BUILD_LINUX_ARM64" = "1" ] ; then
        export BUILD_DIR=build_linux-arm64
        ./artifact/${BUILD_DIR}/${BUILD_TYPE}/${EXE_NAME} | grep "${MESSAGE}"
    fi

    if [ "$BUILD_LINUX_ARM32" = "1" ] ; then
        export BUILD_DIR=build_linux-arm32
        ./artifact/${BUILD_DIR}/${BUILD_TYPE}/${EXE_NAME} | grep "${MESSAGE}"
    fi
fi

if [ "$(uname)" = 'Darwin' ] ; then
    if [ "$(uname -p)" = 'i386' ]; then
        export BUILD_DIR=build_osx-x64
        ./artifact/${BUILD_DIR}/${BUILD_TYPE}/${EXE_NAME} | grep "${MESSAGE}"
    fi
    if [ "$(uname -p)" = 'arm' ]; then
        export BUILD_DIR=build_osx-arm64
        ./artifact/${BUILD_DIR}/${BUILD_TYPE}/${EXE_NAME} | grep "${MESSAGE}"
    fi
fi

if [ $? -ne 0 ]; then
    echo "${MESSAGE} is not found. Test failed." >&2
    exit 1
else
    echo "${MESSAGE} is found. Test succeeded."
    exit 0
fi
