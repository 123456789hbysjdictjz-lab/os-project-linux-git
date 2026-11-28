#include <iostream>

int square_num(int x) {
    return x * x;
}

int main() {
    int num = 7;
    std::cout << "C++ (compiled via g++) -> Square of " << num
              << " is " << square_num(num) << std::endl;
    return 0;
}
