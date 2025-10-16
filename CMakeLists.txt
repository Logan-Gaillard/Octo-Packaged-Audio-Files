cmake_minimum_required(VERSION 3.16)
project(opaf LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ==== Options ====
option(BUILD_LIB "Build as shared library" OFF)

# ==== Cross-compilation automatique ====
if(DEFINED CROSS_TARGET)
    message(STATUS "🔧 Compilation croisée demandée vers : ${CROSS_TARGET}")

    if(CROSS_TARGET STREQUAL "Windows")
        set(CMAKE_TOOLCHAIN_FILE "${CMAKE_SOURCE_DIR}/toolchains/toolchain-windows.cmake" CACHE PATH "" FORCE)
    elseif(CROSS_TARGET STREQUAL "Android")
        set(CMAKE_TOOLCHAIN_FILE "${CMAKE_SOURCE_DIR}/toolchains/toolchain-android.cmake" CACHE PATH "" FORCE)
    else()
        message(FATAL_ERROR "❌ CROSS_TARGET inconnu : ${CROSS_TARGET}")
    endif()
else()
    message(STATUS "🖥️ Compilation native détectée (${CMAKE_SYSTEM_NAME})")
endif()

# ==== Organisation des sorties ====
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/lib)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/lib)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)

# ==== Include et sources ====
include_directories(${CMAKE_SOURCE_DIR}/include)

# ==== Cible principale ====
if(BUILD_LIB)
    add_library(opaf SHARED ${SOURCES})
    message(STATUS "📦 Build type : Librairie partagée")
else()
    add_executable(opaf src/main.cpp ${SOURCES})
    message(STATUS "🚀 Build type : Exécutable")
endif()

# ==== Macros spécifiques à l'OS ====
if(WIN32)
    target_compile_definitions(opaf PRIVATE OPAF_WINDOWS)
elseif(ANDROID)
    target_compile_definitions(opaf PRIVATE OPAF_ANDROID)
elseif(UNIX)
    target_compile_definitions(opaf PRIVATE OPAF_LINUX)
endif()

message(STATUS "✅ Configuration terminée pour ${CMAKE_SYSTEM_NAME}")
