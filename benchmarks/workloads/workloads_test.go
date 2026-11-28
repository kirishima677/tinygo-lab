package workloads

import "testing"

func TestKernels(t *testing.T) {
	if Sum([]uint32{0xffffffff, 2}) != 1 {
		t.Fatal("unsigned overflow")
	}
	n, b := Decode([]byte{'A', 0xe3, 0x81, 0x82, 0xff})
	if n != 3 || b != 1 {
		t.Fatalf("decode: %d %d", n, b)
	}
	n, b = Decode([]byte("\ufffd"))
	if n != 1 || b != 0 {
		t.Fatal("valid replacement character")
	}
	if Find([]byte("abc"), []byte("bc")) != 1 || Find([]byte("abc"), nil) != 0 || Find(nil, []byte("x")) != -1 {
		t.Fatal("search boundaries")
	}
	dst := make([]byte, 2)
	if Copy(dst, []byte("abc")) != 2 || string(dst) != "ab" {
		t.Fatal("copy bounds")
	}
}

var sink uint32

func BenchmarkMix(b *testing.B) {
	x := uint32(37)
	for i := 0; i < b.N; i++ {
		x = Mix(x, 1000)
	}
	sink = x
}
