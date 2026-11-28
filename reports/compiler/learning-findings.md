# 主要実験から学べること

実験日: 2026-11-29。ホストはmacOS 26.6.2 / arm64、Go 1.27.3、TinyGo 0.44.0（内部LLVM 22.1.4）、外部LLVM 22.1.8。OPT=2、GC/scheduler/panicは指定ターゲットの既定値。個々のビルドメタデータは生成物の隣に保存。実行性能の測定や実機実行は行っていない。

今回はDWARFを[保留課題](../open-issues.md)として扱い、IR・逆アセンブリ・診断から学習資料を充実させた。初期構築の成功件数とは別に、今回の実行コマンド単位でPASS 16件、FAIL 0件。実行時間や実機動作の検証を含めた件数ではない。

| 実験 | 確認できたこと | レポート |
|---|---|---|
| 最適化 | O0/1/2/s/zでファイル容量が変化。速度の順位とは別 | [既存の比較](../benchmarks/initial-optimization.md) |
| 境界チェック | 除去に加え、検査のループ外への移動も観測 | [境界検査](bounds-check.md) |
| 脱出解析 | Goの診断とTinyGo最終IRは異なる段階。構文だけでは割当てを断定できない | [脱出解析](../memory/escape-analysis.md) |
| メモリ配置 | 固定幅構造体の配置とポインタ/intの幅を分けて比較 | [配置](../memory/memory-layout.md) |
| CPU比較 | Thumb/Thumb-2/RISC-Vで演算結果は同じでも命令構成が異なる | [生成命令](../architecture/cross-architecture.md) |

最適化レベルの表は初期構築時の既存測定で、今回取り直したものではない。その他4テーマは今回収集・読解した。

## 今回の再現コマンドと終了コード

| チェック | 終了コード | コマンド |
|---|---|---|
| bounds-O0 | 0 | `make ir disasm symbols TARGET=pico2 OPT=0 PKG=./experiments/bounds-check` |
| bounds-O2 | 0 | `make ir disasm symbols TARGET=pico2 OPT=2 PKG=./experiments/bounds-check` |
| bounds-run | 0 | `make run PKG=./experiments/bounds-check` |
| escape-tinygo | 0 | `make allocs ir PKG=./experiments/escape-analysis` |
| escape-go | 0 | `go build -gcflags="-m=2" -o build/learning/escape-go ./experiments/escape-analysis` |
| escape-run | 0 | `make run PKG=./experiments/escape-analysis` |
| layout-go | 0 | `go run ./experiments/memory-layout` |
| layout-tinygo | 0 | `make run PKG=./experiments/memory-layout` |
| layout-pico | 0 | `make ir TARGET=pico PKG=./experiments/memory-layout` |
| cpu-pico | 0 | `make ir disasm symbols size headers TARGET=pico PKG=./experiments/cross-architecture` |
| layout-pico2 | 0 | `make ir TARGET=pico2 PKG=./experiments/memory-layout` |
| cpu-pico2 | 0 | `make ir disasm symbols size headers TARGET=pico2 PKG=./experiments/cross-architecture` |
| layout-esp32c3-generic | 0 | `make ir TARGET=esp32c3-generic PKG=./experiments/memory-layout` |
| cpu-esp32c3-generic | 0 | `make ir disasm symbols size headers TARGET=esp32c3-generic PKG=./experiments/cross-architecture` |
| cpu-host | 0 | `make ir disasm symbols size headers PKG=./experiments/cross-architecture` |
| tests | 0 | `make test` |

生データはbuild/learningと各実験のbuild以下に保存し、重要な観測と抜粋を本レポート群に残した。境界検査のO0/O2比較はPico 2だけ、脱出解析はホスト、クロス配置と命令はARM/RISC-Vだけを確認。普遍的な最適化保証や実機性能として読まない。

## 読み進め方

1. 元ソースから結果を予想する。
2. IRの対象関数が存在するか、引数が特殊化されていないか確認する。
3. 最終命令をシンボル範囲で読み、埋めバイトを命令として数えない。
4. 実行済みとコンパイル時解析、要求メモリと実消費量を分けて記録する。

次は入力分布と測定条件を揃えた速度・メモリの実験を設計できる。DWARF解決はその前提条件にしない。
