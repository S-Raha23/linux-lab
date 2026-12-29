#include "../util/config.h"
#include <cassert>

int main() {
    assert(parsePort("80") == 80);
}
