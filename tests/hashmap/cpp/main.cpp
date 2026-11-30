// Hand-written hash map: open addressing, linear probing, u64 keys/values.
// Same design as tests/hashmap/c/main.c. Usage: hashmap <n>. Prints sum of found values.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <optional>
#include <vector>

static uint64_t rng_state = 12345;

static uint64_t rng_next() {
    uint64_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    rng_state = x;
    return x;
}

class Map {
public:
    explicit Map(int bits) : bits_(bits), keys_(std::size_t{1} << bits, 0),
                             values_(std::size_t{1} << bits, 0) {}

    void put(uint64_t key, uint64_t value) {
        if ((count_ + 1) * 2 > keys_.size()) grow();
        put_no_grow(key, value);
    }

    std::optional<uint64_t> get(uint64_t key) const {
        std::size_t mask = keys_.size() - 1;
        std::size_t s = slot_of(key);
        while (keys_[s] != 0) {
            if (keys_[s] == key) return values_[s];
            s = (s + 1) & mask;
        }
        return std::nullopt;
    }

private:
    std::size_t slot_of(uint64_t key) const {
        return static_cast<std::size_t>((key * 11400714819323198485ull) >> (64 - bits_));
    }

    void put_no_grow(uint64_t key, uint64_t value) {
        std::size_t mask = keys_.size() - 1;
        std::size_t s = slot_of(key);
        while (keys_[s] != 0) {
            if (keys_[s] == key) { values_[s] = value; return; }
            s = (s + 1) & mask;
        }
        keys_[s] = key;
        values_[s] = value;
        count_++;
    }

    void grow() {
        Map bigger(bits_ + 1);
        for (std::size_t i = 0; i < keys_.size(); i++)
            if (keys_[i] != 0) bigger.put_no_grow(keys_[i], values_[i]);
        *this = std::move(bigger);
    }

    int bits_;
    std::vector<uint64_t> keys_;
    std::vector<uint64_t> values_;
    std::size_t count_ = 0;
};

int main(int argc, char **argv) {
    if (argc < 2) { std::fprintf(stderr, "usage: hashmap <n>\n"); return 1; }
    uint64_t n = std::strtoull(argv[1], nullptr, 10);

    std::vector<uint64_t> inserted(n);
    Map m(4);
    for (uint64_t i = 0; i < n; i++) {
        uint64_t k = rng_next();
        inserted[i] = k;
        m.put(k, i);
    }

    uint64_t sum = 0;
    for (uint64_t k : inserted)
        if (auto v = m.get(k)) sum += *v;
    for (uint64_t i = 0; i < n; i++)
        if (auto v = m.get(rng_next())) sum += *v;

    std::printf("%llu\n", static_cast<unsigned long long>(sum));
    return 0;
}
