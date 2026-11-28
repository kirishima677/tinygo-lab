package main

var global = 37
var pointerSink *int
var sliceSink []byte
var interfaceSink interface{}
var closureSink func() int

//go:noinline
func local(x int) int { y := x + 1; return y }

//go:noinline
func localPointer(x int) int { p := &x; *p++; return *p }

//go:noinline
func returnedPointer(x int) *int { return &x }

//go:noinline
func capture(x int) func() int { return func() int { x++; return x } }

//go:noinline
func box(x int) interface{} { return x }

//go:noinline
func allocate(n int) []byte { return make([]byte, n) }

func main() {
	pointerSink = returnedPointer(global)
	sliceSink = allocate(global)
	interfaceSink = box(global)
	closureSink = capture(global)
	println(local(global), localPointer(global), *pointerSink, len(sliceSink), interfaceSink.(int), closureSink())
}
