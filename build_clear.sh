#!/bin/bash

if [ -d "./artifact" ]; then
    rm -rf ./artifact
fi

if [ -d "./vs" ]; then
    rm -rf ./vs
fi

if [ -d "bin" ]; then
    rm -rf bin
fi
if [ -d "build_linux-x86" ]; then
    rm -rf build_linux-x86
fi
if [ -d "build_linux-arm32" ]; then
    rm -rf build_linux-arm32
fi
if [ -d "build_linux-arm64" ]; then
    rm -rf build_linux-arm64
fi
if [ -d "build_osx-x64" ]; then
    rm -rf build_osx-x64
fi
if [ -d "build_osx-arm64" ]; then
    rm -rf build_osx-arm64
fi
