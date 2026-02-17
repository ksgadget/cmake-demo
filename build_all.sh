#!/bin/bash

export EXE_NAME=cmake-demo
export BUILD_LINUX_X64=1

if [ $# = 0 ]; then
    export BUILD_TYPE="Release"
else
    if [ "$1" == "Release" ]; then
        export BUILD_TYPE=$1
    elif [ "$1" == "Debug" ]; then
        export BUILD_TYPE=$1
    else
        echo "Please enter Relase or Debug!!!"
        exit 1
    fi
fi

echo "BUILD_TYPE=${BUILD_TYPE}"

if [ "${BUILD_DETAIL}" == "1" ]; then
    VERBOSE_FLAG="ON"
else
    VERBOSE_FLAG="OFF"
fi

if uname | grep -iq linux; then
    export ARCH_X64=0
    export ARCH_ARM64=0
    export ARCH_ARM32=0

    if [ "$BUILD_LINUX_X64" == "1" ]; then
        export ARCH_X64=1
        export BUILD_DIR=build_linux-x86
        rm -rf ${BUILD_DIR}
        mkdir -p ${BUILD_DIR}
        cmake -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_VERBOSE_MAKEFILE:BOOL=${VERBOSE_FLAG} -DCMAKE_BUILD_TYPE=${BUILD_TYPE} -S . -B ${BUILD_DIR} 2>&1 | tee rfp_api_linux_x64_cmake.log
        cmake --build ${BUILD_DIR} --config ${BUILD_TYPE} 2>&1 | tee rfp_api_linux_x64_cmake_build.log
        export ARCH_X64=0
        mkdir -p artifact/${BUILD_DIR}/${BUILD_TYPE}
        cp ${BUILD_DIR}/${EXE_NAME}/${EXE_NAME} artifact/${BUILD_DIR}/${BUILD_TYPE}
    fi

    if [ "$BUILD_LINUX_ARM64" == "1" ]; then
        export ARCH_ARM64=1
        export BUILD_DIR=build_linux-arm64
        rm -rf ${BUILD_DIR}
        mkdir -p ${BUILD_DIR}
        cmake -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_VERBOSE_MAKEFILE:BOOL=${VERBOSE_FLAG} -DCMAKE_BUILD_TYPE=${BUILD_TYPE} -S . -B ${BUILD_DIR} 2>&1 | tee rfp_api_linux_arm64_cmake.log
        cmake --build ${BUILD_DIR} --config ${BUILD_TYPE} 2>&1 | tee rfp_api_linux_arm64_cmake_build.log
        export ARCH_ARM64=0
        mkdir -p artifact/${BUILD_DIR}/${BUILD_TYPE}
        cp ${BUILD_DIR}/${EXE_NAME}/${EXE_NAME} artifact/${BUILD_DIR}/${BUILD_TYPE}
    fi

    if [ "$BUILD_LINUX_ARM32" == "1" ]; then
        export ARCH_ARM32=1
        export BUILD_DIR=build_linux-arm32
        rm -rf ${BUILD_DIR}
        mkdir -p ${BUILD_DIR}
        cmake -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_VERBOSE_MAKEFILE:BOOL=${VERBOSE_FLAG} -DCMAKE_BUILD_TYPE=${BUILD_TYPE} -S . -B ${BUILD_DIR} 2>&1 | tee rfp_api_linux_arm32_cmake.log
        cmake --build ${BUILD_DIR} --config ${BUILD_TYPE} 2>&1 | tee rfp_api_linux_arm32_cmake_build.log
        export ARCH_ARM32=0
        mkdir -p artifact/${BUILD_DIR}/${BUILD_TYPE}
        cp ${BUILD_DIR}/${EXE_NAME}/${EXE_NAME} artifact/${BUILD_DIR}/${BUILD_TYPE}
    fi
fi

if [ "$(uname)" == 'Darwin' ]; then
    if [ "$(uname -p)" = 'i386' ]; then
	    # export PATH="/usr/lib/ccache:$PATH"
        export ARCH_OSX_X64=1
        export BUILD_DIR=build_osx-x64
        rm -rf ${BUILD_DIR}
        cmake -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_VERBOSE_MAKEFILE:BOOL=${VERBOSE_FLAG} -DCMAKE_BUILD_TYPE=${BUILD_TYPE} -S . -B ${BUILD_DIR} 2>&1 | tee rfp_api_osx_x64_cmake.log
        cmake --build ${BUILD_DIR} --config ${BUILD_TYPE} 2>&1 | tee rfp_api_osx_x64_cmake_build.log
        export ARCH_OSX_X64=0
        mkdir -p artifact/${BUILD_DIR}/${BUILD_TYPE}
        cp ${BUILD_DIR}/${EXE_NAME}/${EXE_NAME} artifact/${BUILD_DIR}/${BUILD_TYPE}
    fi
    if [ "$(uname -p)" = 'arm' ]; then
	    export PATH="/usr/lib/ccache:$PATH"
        export ARCH_OSX_ARM64=1
        export BUILD_DIR=build_osx-arm64
        rm -rf ${BUILD_DIR}
        cmake -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_VERBOSE_MAKEFILE:BOOL=${VERBOSE_FLAG} -DCMAKE_BUILD_TYPE=${BUILD_TYPE} -S . -B ${BUILD_DIR} 2>&1 | tee rfp_api_osx_arm64_cmake.log
        cmake --build ${BUILD_DIR} --config ${BUILD_TYPE} 2>&1 | tee rfp_api_osx_arm64_cmake_build.log
        export ARCH_OSX_ARM64=0
        mkdir -p artifact/${BUILD_DIR}/${BUILD_TYPE}
        cp ${BUILD_DIR}/${EXE_NAME}/${EXE_NAME} artifact/${BUILD_DIR}/${BUILD_TYPE}
    fi
fi
