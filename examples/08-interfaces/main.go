package main

type Scorer interface{ Score() int }
type Item struct{ N int }

func (i Item) Score() int { return i.N * 3 }

//go:noinline
func dispatch(s Scorer) int { return s.Score() }
func main() {
	var s Scorer = Item{7}
	println(dispatch(s))
	if i, ok := s.(Item); ok {
		println(i.N)
	}
	switch v := s.(type) {
	case Item:
		println(v.Score())
	default:
		println(0)
	}
}
