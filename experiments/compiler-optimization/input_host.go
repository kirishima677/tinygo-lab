//go:build !tinygo

package main

import "sync/atomic"

func runtimeInput() uint32 { return atomic.LoadUint32(&input) }
