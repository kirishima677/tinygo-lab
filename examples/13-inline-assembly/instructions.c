//go:build cgo && (arm64 || amd64 || arm || riscv64)

__attribute__((noinline)) void cpu_nop(void) { __asm__ volatile("nop"); }
__attribute__((noinline)) void compiler_barrier(void) { __asm__ volatile("" ::: "memory"); }
