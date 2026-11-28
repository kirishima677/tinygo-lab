# CPU比較

目的: CPU比較について同じ入力で生成物を比較する。実装は[main.go](main.go)。
仮説: 最適化、ポインタ幅、CPU命令、ランタイムが結果を変える。未測定の値は仮説として扱う。

```bash
make all TARGET=pico2 PKG=./experiments/cross-architecture
make all TARGET=esp32c3-generic PKG=./experiments/cross-architecture
```

評価: 各設定のIR・シンボル・逆アセンブリ・サイズを対応付ける。関数が消失していればインライン化と定数伝播を区別し、ソース行数で性能を判断しない。
[実験テンプレート](../../templates/experiment.md)に条件と生データの場所を記録する。初期結果は[検証報告](../../reports/initial-setup.md)を参照。

整数入力はTinyGoでvolatile load、標準Goでatomic loadを使い、定数伝播による関数消失を抑える。入力37はC版と揃える。入力ロードは演算自体の費用と分けて扱う。関数残存をシンボルで確認する。

[観測結果と考察](../../reports/architecture/cross-architecture.md) / [主要実験一覧](../../reports/compiler/learning-findings.md)
