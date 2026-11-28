package main

var input uint32 = 37

//go:noinline
func multiply(x uint32) uint32 { return x * 8 }

//go:noinline
func divide(x uint32) uint32 { return x / 8 }

//go:noinline
func modulo(x uint32) uint32 { return x % 8 }

//go:noinline
func arithmetic(x uint32, y uint32) uint32 { return x + y + (x - y) + x*y + x/y + x%y + x/7 }

//go:noinline
func widths(a int8, b int16, c int32, d int64) int64 { return int64(a) + int64(b) + int64(c) + d }

//go:noinline
func unsigned(a uint8, b uint16, c uint32, d uint64) uint64 {
	return uint64(a) + uint64(b) + uint64(c) + d
}
func main() {
	x := runtimeInput()
	println(multiply(x), divide(x), modulo(x), arithmetic(x, 3), widths(-1, -2, -3, -4), unsigned(255, 65535, x, 1))
	var u uint8 = 255
	u++
	println(u)
}
