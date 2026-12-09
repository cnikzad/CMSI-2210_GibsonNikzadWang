#include <stdio.h>
#include <stdint.h>

int main(void)
{
    uint32_t value = 0x01020304;
    unsigned char *bytePtr = (unsigned char *)&value;
    size_t i;

    printf("Test value: 0x%08X\n", (unsigned int)value);
    printf("Bytes as stored in memory (lowest address first):\n");
    for (i = 0; i < sizeof(value); i++) {
        printf("  address %p : 0x%02X\n", (void *)(bytePtr + i), bytePtr[i]);
    }

    if (bytePtr[0] == 0x04) {
        printf("\nThis computer is LITTLE-ENDIAN.\n");
        printf("(Least significant byte is stored at the lowest address.)\n");
    } else if (bytePtr[0] == 0x01) {
        printf("\nThis computer is BIG-ENDIAN.\n");
        printf("(Most significant byte is stored at the lowest address.)\n");
    } else {
        printf("\nThis computer uses an unusual (mixed) byte order.\n");
    }

    return 0;
}