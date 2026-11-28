# リンカと起動処理

リンカはオブジェクトと静的ライブラリのシンボルを解決し、再配置を適用し、メモリへ配置する。リンカスクリプトのMEMORYは領域、SECTIONSは配置規則。VMAとLMA、アラインメント、予約領域を照合する。
```mermaid
flowchart TD
 A[Boot ROM or bootloader] --> B[Vector and reset entry]
 B --> C[Initial stack and processor state]
 C --> D[Copy data and zero bss]
 D --> E[Clock and runtime initialization]
 E --> F[Package init]
 F --> G[main]
```
これは典型的なCortex-Mの概念図。ベクタテーブルの初期SPとreset handler、.dataコピー、.bssゼロ化の実装順はターゲットで確認する。XIPはFlash等から直接命令を実行する方式で、Flash操作中の実行制約に注意する。
導入済みpico2.jsonはrp2350を継承し、rp2350はcortex-m33を継承する。rp2350.ld、src/device/rp/rp2350.s、embedded blockを参照し、UF2生成設定とELF解析用出力を分ける。Boot ROMとユーザーファームウェアの責務を混ぜない。実機起動順序の追跡は未検証。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
