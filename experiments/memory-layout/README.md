# メモリ配置

目的: メモリ配置について同じ入力で生成物を比較する。実装は[main.go](main.go)。
仮説: 最適化、ポインタ幅、CPU命令、ランタイムが結果を変える。未測定の値は仮説として扱う。

```bash
go run ./experiments/memory-layout
make all TARGET=pico2 PKG=./experiments/memory-layout
```

評価: 各設定のIR・シンボル・逆アセンブリ・サイズを対応付ける。関数が消失していればインライン化と定数伝播を区別し、ソース行数で性能を判断しない。
クロスビルドのサイズ値はIR定数からの解析であり、実機出力ではない。
[実験テンプレート](../../templates/experiment.md)に条件と生データの場所を記録する。初期結果は[検証報告](../../reports/initial-setup.md)を参照。

[観測結果と考察](../../reports/memory/memory-layout.md) / [主要実験一覧](../../reports/compiler/learning-findings.md)
