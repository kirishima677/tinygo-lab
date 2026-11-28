package main

import "math/bits"

var input uint32 = 0x12345678

//go:noinline
func bitwise(x uint32) uint32 { return ((x & 255) | 256) ^ (^x >> 4) ^ (x << 3) ^ (x &^ 8) }
func main() {
	x := input
	println(bitwise(x), int32(x)>>3, x>>3, bits.OnesCount32(x), bits.RotateLeft32(x, 7))
}
