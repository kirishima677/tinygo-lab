# Cardputer-Adv評価

Cardputer-Advの公式製品ページではStamp-S3A（ESP32-S3FN8）、1.14インチLCD、56キー、ES8311、BMI270、microSD、1500mAhバッテリーを確認した。初代Cardputerの回路図やピン表を流用しない。Flashは8MB、LCDはST7789V2（240×135）。SRAM/PSRAMはSoC・モジュール仕様との照合を継続する。
TinyGo 0.44.0にはesp32s3-genericがあるがCardputer-Adv専用定義は一覧にない。CPU対応から無線・TLS・周辺機器対応を推論できない。

| 機能 | 公式対応 | ビルド確認 | 実機確認 | 課題 |
|---|---|---|---|---|
| CPU起動 | 汎用S3定義あり | 結果はレポート参照 | 未検証 | 専用起動とFlash配置 |
| GPIO | machine実装の個別照合が必要 | 未検証 | 未検証 | ピン競合 |
| LCD | 未確認 | 未検証 | 未検証 | コントローラ、SPI、バックライト |
| キーボード | 未確認 | 未検証 | 未検証 | Adv固有制御 |
| microSD | 未確認 | 未検証 | 未検証 | SPI、FS、バッファ |
| Wi-Fi | 未確認 | 未検証 | 未検証 | スタックとドライバ |
| HTTPS | 未確認 | 未検証 | 未検証 | HTTP/TLS、証明書、メモリ |
| 日本語表示 | 未確認 | 未検証 | 未検証 | UTF-8、フォント、キャッシュ |

USB、Bluetooth、I2S、codec、ADC、電源管理、battery監視も未検証。汎用ターゲットのビルド成功は製品の起動確認ではない。
```mermaid
flowchart TD
 A[Application] --> B[Platform independent core]
 B --> C[HTML tokenizer]
 B --> D[UTF-8 decoder]
 B --> E[Text layout]
 B --> F[Font cache]
 B --> G[URL parser]
 B --> H[Platform abstraction]
 H --> I[PC backend]
 H --> J[Cardputer-Adv backend]
```
ストリーミング入力、固定長バッファ、表示に必要な字形のみのキャッシュで上限を見積もる。これは将来案で、実装・性能は未検証。既存のC/C++・PlatformIO開発方針から独立した評価として進める。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 公式ピン表の確認

[公式仕様・PinMap](https://docs.m5stack.com/en/core/Cardputer-Adv)の2026-11-28確認結果。実機確認ではない。利用前に基板リビジョンと回路図を照合する。

| 機能 | GPIO |
|---|---|
| LCD BL / RST / RS / DAT / SCK / CS | 38 / 33 / 34 / 35 / 36 / 37 |
| Keyboard TCA8418 SDA / SCL / INT | 8 / 9 / 11 |
| microSD CS / MOSI / CLK / MISO | 12 / 14 / 40 / 39 |
| ES8311 SDA / SCL / SCLK / ASDOUT / LRCK / DSDIN | 8 / 9 / 41 / 46 / 43 / 42 |
| Battery ADC | 10 |

GPIO38はRGB LED電源とLCDバックライトを共有する。キーボードは初代の74HC138方式ではなくTCA8418。公式ページには2026-07-13の電池容量変更が記載され、個体との照合が必要。
