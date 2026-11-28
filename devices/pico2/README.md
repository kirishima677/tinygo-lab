# pico2

TinyGo 0.44.0のターゲット一覧で`pico2`を確認。ターゲット存在は実機動作を保証しない。
GPIO、UART、SPI、I2C、timerは基板回路図とmachine定義を確認してから実装する。電源電圧・GND・ピン競合を確認し、書込みは明示操作とする。
pico2はCortex-M33。Hazard3 RISC-V向け定義は今回確認していない。LED=GPIO25、UART0 TX=GPIO0/RX=GPIO1を導入済みboard_pico2.goで確認。Pico 2 Wとは区別する。

[実機テンプレート](../../templates/hardware-validation.md)、[参照資料](../../docs/references.md)、[検証状態](../../reports/initial-setup.md)。
