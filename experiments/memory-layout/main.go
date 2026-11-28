package main

import "unsafe"

type A struct {
	Flag  uint8
	Value uint32
	Mode  uint8
}
type B struct {
	Value uint32
	Flag  uint8
	Mode  uint8
}

//go:noinline
func value(a A) uint32 { return a.Value }

//go:noinline
func pointer(a *A) uint32 { return a.Value }
func main() {
	a := A{1, 37, 2}
	b := B{}
	println(unsafe.Sizeof(a), unsafe.Alignof(a), unsafe.Offsetof(a.Value), unsafe.Sizeof(b), unsafe.Offsetof(b.Mode), unsafe.Sizeof(int(0)), unsafe.Sizeof(&a))
	println(value(a), pointer(&a))
}
