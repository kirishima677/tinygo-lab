# 実機デバッグ

UARTは物理シリアル、USB CDCはUSB上の仮想シリアル。GND・電圧とボーレート、リセット時のポート変化を確認する。SWD/JTAGはデバッグプローブでCPUへ接続し、OpenOCD等がGDBサーバーとなる。
ブレークポイントは命令停止、ウォッチポイントはデータアクセス停止。ハードウェア資源数とFlash上の制約がある。step/nextはソース単位、stepi/nextiは命令単位で動く。
```text
break main.main
continue
step
stepi
next
nexti
info registers
disassemble
backtrace
print variable
watch variable
x/16wx ADDRESS
```
最適化後の変数やコールスタックは復元できない場合がある。ハードフォルトではPC/LR/SPと例外フレーム、fault status、メモリアクセス先、リセット原因を保存する。UARTだけでは停止直前ログが失われることがある。
`make flash TARGET=pico2 PKG=./devices/pico2/gpio CONFIRM_FLASH=yes`はユーザーが配線・基板を確認して実行する。tinygo gdbも書込みを伴い得る。初期作業ではプローブ接続・書込み・実機実行を行わない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
