mkdir -p build/android && cd build/android
cmake ../.. -DCROSS_TARGET=Android
cmake --build .