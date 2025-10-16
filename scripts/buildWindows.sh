mkdir -p build/windows && cd build/windows
cmake ../.. -DCROSS_TARGET=Windows
cmake --build .