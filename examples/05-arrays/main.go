package main

var input = [4]int{1, 2, 3, 4}

//go:noinline
func index(a []int, i int) int { return a[i] }

//go:noinline
func sum(a []int) int {
	s := 0
	for i := 0; i < len(a); i++ {
		s += a[i]
	}
	return s
}
func main() {
	a := input
	b := a
	s := b[:]
	copy(s, a[:])
	matrix := [2][2]int{{1, 2}, {3, 4}}
	println(index(s, 2), sum(s), matrix[1][1])
}
