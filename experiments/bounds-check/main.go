package main

var input = [4]int{1, 2, 3, 4}
var other = [8]int{5, 6, 7, 8, 9, 10, 11, 12}

//go:noinline
func fixed(a *[4]int, i int) int { return a[i] }

//go:noinline
func index(a []int, i int) int { return a[i] }

//go:noinline
func indexed(a []int) int {
	s := 0
	for i := 0; i < len(a); i++ {
		s += a[i]
	}
	return s
}

//go:noinline
func ranged(a []int) int {
	s := 0
	for _, v := range a {
		s += v
	}
	return s
}

//go:noinline
func paired(a, b []int) int {
	s := 0
	for i := range a {
		s += a[i] + b[i]
	}
	return s
}

//go:noinline
func pairedChecked(a, b []int) int {
	if len(a) != len(b) {
		return -1
	}
	s := 0
	for i := range a {
		s += a[i] + b[i]
	}
	return s
}

func main() {
	i, n, m := runtimeInputs()
	// Slice creation is independently checked in main; inspect each callee separately.
	a, b := input[:n%5], other[:m%9]
	println(fixed(&input, i), index(a, i), indexed(a), ranged(a), paired(a, b), pairedChecked(a, b))
}
