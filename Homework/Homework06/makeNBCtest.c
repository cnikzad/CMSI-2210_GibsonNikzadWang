#include <stdio.h>
#include <stdint.h>
#include <arpa/inet.h>  
#include "makeNBOC.c"

static void printBytes(uint32_t value)
{
    unsigned char *bytePtr = (unsigned char *)&value;
    size_t i;

    for (i = 0; i < sizeof(value); i++) {
        printf("%02X ", bytePtr[i]);
    }
}

int main(void)
{
    uint32_t tests[] = { 0x01020304u, 0x12345678u, 0xDEADBEEFu,
                         0x000000FFu, 0x00000000u, 0xFFFFFFFFu };
    size_t numTests = sizeof(tests) / sizeof(tests[0]);
    size_t i;
    int passed = 0;

    printf("Host byte order : %s\n",
           isLittleEndian() ? "LITTLE-ENDIAN" : "BIG-ENDIAN");
    printf("Swap needed for Network Byte Order (big-endian)? %s\n\n",
           needsSwap() ? "YES" : "NO");

    for (i = 0; i < numTests; i++) {
        uint32_t host = tests[i];
        uint32_t nbo  = makeNBO(host);
        uint32_t ref  = htonl(host);
        int match     = (nbo == ref);

        printf("Test %zu\n", i + 1);
        printf("  Host value       : 0x%08X   memory: ", (unsigned int)host);
        printBytes(host);
        printf("\n");
        printf("  makeNBO() result : 0x%08X   memory: ", (unsigned int)nbo);
        printBytes(nbo);
        printf("\n");
        printf("  htonl() result   : 0x%08X\n", (unsigned int)ref);
        printf("  ntohl() round-trip back to host: 0x%08X\n",
               (unsigned int)ntohl(nbo));
        printf("  makeNBO() matches htonl()? %s\n\n", match ? "YES" : "NO");

        if (match) {
            passed++;
        }
    }

    printf("%d of %zu tests passed.\n", passed, numTests);
    return (passed == (int)numTests) ? 0 : 1;
}