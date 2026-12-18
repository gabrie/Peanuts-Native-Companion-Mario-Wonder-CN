#!/bin/bash
set -x
export PATH=/opt/bananative-env/bin:$PATH
cd /opt/peanuts-work/eden-duo-companions
cmake -S native/modules -B build-native-android -G Ninja   -DEDEN_SOURCE_ROOT=/opt/peanuts-work/eden-duo   -DCMAKE_TOOLCHAIN_FILE="/opt/peanuts-work/android-sdk/ndk/28.2.13676358/build/cmake/android.toolchain.cmake"   -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-24 -DANDROID_STL=c++_static   -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DEDEN_ACNH_BUILD_DIAGNOSTICS=OFF || exit 1
cmake --build build-native-android --parallel 4 --target dsmod-wonder || exit 1
find build-native-android -name "010015100B514000.so" -exec ls -l {} \;
echo BUILD_DONE
