package main

import "testing"

func TestCRC32(t *testing.T) {
	if CRC32([]byte("123456789")) != 0xcbf43926 || CRC32(nil) != 0 {
		t.Fatal("IEEE CRC32 known-answer mismatch")
	}
}
