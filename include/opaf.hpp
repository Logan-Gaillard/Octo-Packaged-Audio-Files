#pragma once
#include <cstdint>
#include <string>
#include <vector>

namespace opaf {
    struct Entry {
        std::string name;
        std::vector<uint8_t> data;
    };

    bool write(const std::string& path, const std::vector<Entry>& entries);
    std::vector<Entry> read(const std::string& path);
}