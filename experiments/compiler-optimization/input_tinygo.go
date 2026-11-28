//go:build tinygo

package main

import "runtime/volatile"

var runtimeValue = volatile.Register32{Reg: 37}

func runtimeInput() uint32 { return runtimeValue.Get() }
