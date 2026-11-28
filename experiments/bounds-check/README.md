# 境界検査

目的: 境界検査について同じ入力で生成物を比較する。実装は[main.go](main.go)。
仮説: 最適化、ポインタ幅、CPU命令、ランタイムが結果を変える。未測定の値は仮説として扱う。

```bash
make all PKG=./experiments/bounds-check
```

評価: 各設定のIR・シンボル・逆アセンブリ・サイズを対応付ける。関数が消失していればインライン化と定数伝播を区別し、ソース行数で性能を判断しない。
[実験テンプレート](../../templates/experiment.md)に条件と生データの場所を記録する。初期結果は[検証報告](../../reports/initial-setup.md)を参照。

添字と長さはvolatile/atomicで読み、定数化を抑える。既定出力は`3 3 6 6 24 -1`。不正な添字や短い第2スライスを指定するとpanicになり得る。

[観測結果と考察](../../reports/compiler/bounds-check.md) / [主要実験一覧](../../reports/compiler/learning-findings.md)
