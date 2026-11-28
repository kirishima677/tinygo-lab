package main

import (
	"fmt"
	"tinygo-lab/benchmarks/workloads"
)

// CRC32 computes the reflected IEEE polynomial, without a lookup table.
func CRC32(data []byte) uint32 {
	crc := ^uint32(0)
	for _, value := range data {
		crc ^= uint32(value)
		for bit := 0; bit < 8; bit++ {
			mask := uint32(0) - (crc & 1)
			crc = (crc >> 1) ^ (0xedb88320 & mask)
		}
	}
	return ^crc
}

func main() {
	input := []byte{'A', 0xe3, 0x81, 0x82, 0xff}
	dst := make([]byte, len(input))
	copied := workloads.Copy(dst, input)
	count, invalid := workloads.Decode(dst)
	fmt.Printf("sum=%d mix=%d copied=%d crc=%08x runes=%d invalid=%d\n",
		workloads.Sum([]uint32{1, 2, 3, 0xffffffff}), workloads.Mix(37, 10),
		copied, CRC32([]byte("123456789")), count, invalid)
}
