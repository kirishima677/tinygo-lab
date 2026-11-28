// Package workloads contains deterministic, platform-independent kernels.
package workloads

import "unicode/utf8"

// Sum uses modulo 2^32 arithmetic, matching unsigned C.
func Sum(data []uint32) uint32 {
	var total uint32
	for _, v := range data {
		total += v
	}
	return total
}
func Mix(x uint32, n int) uint32 {
	for i := 0; i < n; i++ {
		x ^= x << 13
		x ^= x >> 17
		x ^= x << 5
	}
	return x
}
func Float32(x float32, n int) float32 {
	for i := 0; i < n; i++ {
		x = x*0.999 + 0.001
	}
	return x
}
func Float64(x float64, n int) float64 {
	for i := 0; i < n; i++ {
		x = x*0.999 + 0.001
	}
	return x
}

// Copy returns the number of bytes copied, including when dst is shorter.
func Copy(dst, src []byte) int { return copy(dst, src) }

// Decode returns rune count and invalid byte count. Valid U+FFFD is not an error.
func Decode(data []byte) (int, int) {
	count, bad := 0, 0
	for len(data) > 0 {
		r, n := utf8.DecodeRune(data)
		if r == utf8.RuneError && n == 1 {
			bad++
		}
		count++
		data = data[n:]
	}
	return count, bad
}
func ASCII(data []byte) int {
	n := 0
	for _, c := range data {
		if c < 128 {
			n++
		}
	}
	return n
}
func Find(data, needle []byte) int {
	if len(needle) == 0 {
		return 0
	}
	for i := 0; i+len(needle) <= len(data); i++ {
		match := true
		for j := range needle {
			if data[i+j] != needle[j] {
				match = false
				break
			}
		}
		if match {
			return i
		}
	}
	return -1
}
