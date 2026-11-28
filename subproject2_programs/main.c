#include <stdio.h>

int is_even(int number) {
    return number % 2 == 0;
}

int main(void) {
    int value = 14;
    if (is_even(value)) {
        printf("C (compiled via gcc) -> %d is even.\n", value);
    } else {
        printf("C (compiled via gcc) -> %d is odd.\n", value);
    }
    return 0;
}
