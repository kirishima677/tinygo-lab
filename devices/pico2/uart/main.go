//go:build tinygo && pico2

package main

import (
	"machine"
	"time"
)

func main() {
	uart := machine.UART0
	uart.Configure(machine.UARTConfig{BaudRate: 115200, TX: machine.GPIO0, RX: machine.GPIO1})
	for {
		uart.Write([]byte("TinyGo UART\r\n"))
		time.Sleep(time.Second)
	}
}
