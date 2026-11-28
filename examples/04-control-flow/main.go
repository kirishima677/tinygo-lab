package main

var input = [8]int{1, 2, 3, 4, 5, 6, 7, 8}

//go:noinline
func classify(x int) int {
	if x < 0 {
		return -1
	}
	switch x {
	case 0, 1:
		return 1
	case 2:
		return 2
	case 3:
		return 3
	case 4:
		return 4
	default:
		return 5
	}
}
func main() {
	sum := 0
	for _, x := range input {
		if x%2 == 0 {
			sum += classify(x)
		} else {
			for i := 0; i < 2; i++ {
				sum += x
			}
		}
	}
	println(sum)
}
