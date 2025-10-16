set(CMAKE_SYSTEM_NAME Android)
set(CMAKE_SYSTEM_PROCESSOR arm64-v8a)

set(ANDROID_NDK /chemin/vers/android-ndk)
set(CMAKE_ANDROID_NDK ${ANDROID_NDK})
set(CMAKE_TOOLCHAIN_FILE ${ANDROID_NDK}/build/cmake/android.toolchain.cmake)
set(ANDROID_ABI arm64-v8a)
set(ANDROID_PLATFORM android-21)
