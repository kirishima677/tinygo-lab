//go:build !tinygo

package main

import "sync/atomic"

var indexValue uint32 = 2
var lengthA uint32 = 3
var lengthB uint32 = 4

func runtimeInputs() (int, int, int) {
	return int(atomic.LoadUint32(&indexValue)), int(atomic.LoadUint32(&lengthA)), int(atomic.LoadUint32(&lengthB))
}
