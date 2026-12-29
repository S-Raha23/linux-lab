// Reads n, then n numbers. Prints their sum. Has a bug on purpose: leave it in.
#include <iostream>
int main() {
    int n;
    std::cin >> n;
    unsigned int sum = 0;
    long long x;
    while (n-- > 0 && std::cin >> x) sum += x;
    std::cout << sum << "\n";
}
