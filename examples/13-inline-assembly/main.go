//go:build cgo && (arm64 || amd64 || arm || riscv64)

package main

/*
void cpu_nop(void);
void compiler_barrier(void);
*/
import "C"

func main() { C.compiler_barrier(); C.cpu_nop(); println("nop") }
