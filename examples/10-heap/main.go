package main

var sink []byte
var object *int
var closure func() int

//go:noinline
func allocate(n int) []byte { return make([]byte, n) }

//go:noinline
func capture(x int) func() int { return func() int { x++; return x } }
func main() {
	sink = allocate(37)
	object = new(int)
	*object = 9
	closure = capture(4)
	var storage [64]byte
	b := storage[:32]
	copy(b, []byte("hello"))
	println(len(sink), *object, closure(), b[0])
}
