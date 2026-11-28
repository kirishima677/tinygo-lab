package main

import "testing"

func TestArithmetic(t *testing.T) {
	for _, x := range []uint32{0, 1, 7, 8, 37, 0xffffffff} {
		if multiply(x) != x*8 || divide(x) != x/8 || modulo(x) != x%8 {
			t.Fatalf("mismatch for %d", x)
		}
	}
}
