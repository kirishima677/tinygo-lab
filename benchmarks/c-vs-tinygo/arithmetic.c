#include <stdint.h>
#include <stdio.h>
__attribute__((noinline)) uint32_t multiply(uint32_t x) { return x*8; }
int main(void) { volatile uint32_t input=37; printf("%u\n",multiply(input)); return 0; }
