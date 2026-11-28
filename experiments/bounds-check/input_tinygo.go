//go:build tinygo

package main

import "runtime/volatile"

var indexValue = volatile.Register32{Reg: 2}
var lengthA = volatile.Register32{Reg: 3}
var lengthB = volatile.Register32{Reg: 4}

func runtimeInputs() (int, int, int) {
	return int(indexValue.Get()), int(lengthA.Get()), int(lengthB.Get())
}
