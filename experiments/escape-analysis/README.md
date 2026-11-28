# 脱出解析

目的: 脱出解析について同じ入力で生成物を比較する。実装は[main.go](main.go)。
仮説: 最適化、ポインタ幅、CPU命令、ランタイムが結果を変える。未測定の値は仮説として扱う。

```bash
make allocs PKG=./experiments/escape-analysis
go build -gcflags="-m=2" -o build/escape-go ./experiments/escape-analysis
```

評価: 各設定のIR・シンボル・逆アセンブリ・サイズを対応付ける。関数が消失していればインライン化と定数伝播を区別し、ソース行数で性能を判断しない。
[実験テンプレート](../../templates/experiment.md)に条件と生データの場所を記録する。初期結果は[検証報告](../../reports/initial-setup.md)を参照。

[観測結果と考察](../../reports/memory/escape-analysis.md) / [主要実験一覧](../../reports/compiler/learning-findings.md)
