# 学習ロードマップ

順番は環境→コンパイラ→メモリ→比較→実機→応用。各段階の出口は「説明できること」と「再現できるコマンド」を揃えること。初期検証の完了と個人の習得状況を混同しない。

1. 環境: doctor、ネイティブHello、targets/info、Pico 2とS3のクロスビルド。版差を説明する。
2. コンパイラ: IR/bitcode/asm/disasm、O0/1/2/s/z比較。関数消失の理由を追う。
3. メモリ: セクション、padding、脱出、print-allocs、gc=none、スタック。ファイル容量とRAMを区別する。
4. 性能: Go/TinyGo/C、整数、浮動小数、配列、copy、文字列。同じ入出力と測定条件を作る。
5. 実機: GPIO→UART→SPI/I2C→LCD/storage→FS→Wi-Fi/HTTP/TLS。各段階で電源とピン配置を確認する。
6. 応用: UTF-8、ストリームパーサー、HTML tokenizer、bitmap font、固定バッファ、Cardputer-Adv評価。

実機を利用できなくても1〜4を進められる。次段階へ移る前にテンプレートで失敗・制約も記録する。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 観測結果から学ぶ

[主要実験の考察](../reports/compiler/learning-findings.md)に、境界検査・脱出・配置・CPU比較の実データを整理した。DWARFは[保留課題](../reports/open-issues.md)として管理し、当面の学習を止める条件にしない。
