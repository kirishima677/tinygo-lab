package main

/*
#include <stdint.h>
typedef struct { uint32_t value; } Item;
static uint32_t increment(uint32_t x) { return x+1; }
static void update(Item *item) { item->value++; }
static Item by_value(Item item) { item.value++; return item; }
*/
import "C"

func main() {
	item := C.Item{value: 7}
	C.update(&item)
	result := C.by_value(item)
	println(uint32(C.increment(37)), uint32(result.value))
}
