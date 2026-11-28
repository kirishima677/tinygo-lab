package main

func main() {
	c := make(chan int)
	go func() { c <- 42 }()
	select {
	case x := <-c:
		println(x)
	}
}
