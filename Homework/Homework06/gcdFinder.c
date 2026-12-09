#include <stdio.h>
#include <assert.h>

unsigned long findGCD(unsigned long a, unsigned long b);

int main(void) {
    assert(findGCD(3113041662, 11570925) == 462837);
    printf("test passed\n");
    assert(findGCD(16, 4) == 4);
    printf("test passed\n");
    return 0;
}