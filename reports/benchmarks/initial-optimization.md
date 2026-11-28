# 初期最適化比較

実験日: 2026-11-28。TARGET=pico2、PKG=./examples/02-arithmetic。Go 1.27.3、TinyGo 0.44.0、外部LLVM 23.1.6。`make compare-opt TARGET=pico2`の実測集計。Status=0は一括処理成功、時間はビルドと解析の合計（秒）。単一試行であり性能優劣や統計的有意差は判断しない。

# Optimization comparison

Timing includes build and analysis; not runtime speed.

| OPT | Status | Elapsed seconds | File bytes | Log |
|---|---|---|---|---|
| 0 | 0 | 7 | 687912 | compare-opt-20261128-235212-7414-O0.log |
| 1 | 0 | 7 | 651416 | compare-opt-20261128-235212-7414-O1.log |
| 2 | 0 | 8 | 646680 | compare-opt-20261128-235212-7414-O2.log |
| s | 0 | 7 | 569408 | compare-opt-20261128-235212-7414-Os.log |
| z | 0 | 7 | 545092 | compare-opt-20261128-235212-7414-Oz.log |


ログ列はbuild内の元レポートを基準にした生データ名。Gitには大容量の生データを含めない。ファイル容量はFlash/RAM使用量ではない。

共通C/Go/TinyGoコードの出力一致も確認した（速度は未測定）。

```text
sum=5 mix=1537603288 copied=5 crc=cbf43926 runes=3 invalid=1
```

[方法論](../../docs/17-benchmark-methodology.md) / [初期構築](../initial-setup.md)
