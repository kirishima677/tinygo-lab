package main

type Number interface{ ~int32 | ~uint64 }
type Box[T Number] struct{ Value T }

//go:noinline
func add[T Number](a, b T) T { return a + b }
func main()                  { a := Box[int32]{7}; b := Box[uint64]{11}; println(add(a.Value, 3), add(b.Value, 5)) }
