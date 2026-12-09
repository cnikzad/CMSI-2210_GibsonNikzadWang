#include <stdint.h>

int isLittleEndian(void)
{
    uint32_t value = 0x01020304;
    unsigned char *bytePtr = (unsigned char *)&value;
 
    return (bytePtr[0] == 0x04);
}
int needsSwap(void)
{
    return isLittleEndian();
}
uint32_t swapBytes32(uint32_t value)
{
    return ((value & 0x000000FFu) << 24) |
           ((value & 0x0000FF00u) <<  8) |
           ((value & 0x00FF0000u) >>  8) |
           ((value & 0xFF000000u) >> 24);
}
 
uint32_t makeNBO(uint32_t value)
{
    if (needsSwap()) {
        return swapBytes32(value);
    }
    return value;
}
 
