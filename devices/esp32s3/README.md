# esp32s3

TinyGo 0.44.0のターゲット一覧で`esp32s3-generic`を確認。ターゲット存在は実機動作を保証しない。
GPIO、UART、SPI、I2C、timerは基板回路図とmachine定義を確認してから実装する。電源電圧・GND・ピン競合を確認し、書込みは明示操作とする。
周辺機器コードは未実装、実機は未検証。

[実機テンプレート](../../templates/hardware-validation.md)、[参照資料](../../docs/references.md)、[検証状態](../../reports/initial-setup.md)。
