package main

var sink *int

//go:noinline
func local(x int) int { p := &x; *p++; return *p }

//go:noinline
func escape(x int) *int { return &x }
func main()             { x := 37; sink = escape(x); println(local(x), *sink) }
