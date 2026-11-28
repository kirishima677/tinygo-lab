#include <stdint.h>
#include <stdio.h>
#include <string.h>

static uint32_t sum(const uint32_t *data, size_t length) {
    uint32_t total = 0;
    for (size_t i = 0; i < length; i++) total += data[i];
    return total;
}
static uint32_t mix(uint32_t x, int n) {
    for (int i = 0; i < n; i++) {
        x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    }
    return x;
}
static uint32_t crc32_ieee(const uint8_t *data, size_t length) {
    uint32_t crc = UINT32_MAX;
    for (size_t i = 0; i < length; i++) {
        crc ^= data[i];
        for (int bit = 0; bit < 8; bit++) {
            uint32_t mask = 0u - (crc & 1u);
            crc = (crc >> 1) ^ (0xedb88320u & mask);
        }
    }
    return ~crc;
}
/* Valid Unicode scalar sequences consume their entire width; invalid input
   consumes one byte, matching Go utf8.DecodeRune's RuneError,width=1 rule. */
static size_t utf8_width(const uint8_t *s, size_t n) {
    if (s[0] < 0x80) return 1;
    unsigned width; uint32_t value, minimum;
    if (s[0] >= 0xc2 && s[0] <= 0xdf) { width=2;value=s[0]&0x1f;minimum=0x80; }
    else if (s[0] >= 0xe0 && s[0] <= 0xef) { width=3;value=s[0]&0x0f;minimum=0x800; }
    else if (s[0] >= 0xf0 && s[0] <= 0xf4) { width=4;value=s[0]&7;minimum=0x10000; }
    else return 0;
    if (n < width) return 0;
    for (unsigned j=1;j<width;j++) {
        if ((s[j]&0xc0)!=0x80) return 0;
        value=(value<<6)|(s[j]&0x3f);
    }
    if (value<minimum || value>0x10ffff || (value>=0xd800 && value<=0xdfff)) return 0;
    return width;
}
int main(void) {
    const uint32_t numbers[]={1,2,3,UINT32_MAX};
    const uint8_t input[]={'A',0xe3,0x81,0x82,0xff};
    uint8_t dst[sizeof input];memcpy(dst,input,sizeof input);
    size_t count=0,invalid=0;
    for (size_t i=0;i<sizeof dst;) {
        size_t width=utf8_width(dst+i,sizeof dst-i);
        if (width==0) { invalid++;width=1; }
        count++;i+=width;
    }
    printf("sum=%u mix=%u copied=%zu crc=%08x runes=%zu invalid=%zu\n",
        sum(numbers,4),mix(37,10),sizeof input,
        crc32_ieee((const uint8_t *)"123456789",9),count,invalid);
    return 0;
}
