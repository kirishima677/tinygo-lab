# コンパイラ内部構造

字句解析（Lexing）は文字列をトークンへ、構文解析（Parsing）はASTへ変換する。型検査は演算と名前解決を確認する。Go SSAはGo型と実行モデルに近く、LLVM IRはバックエンド向けの型付き中間表現である。
```mermaid
flowchart TD
 A[Go source] --> B[Parse and type check]
 B --> C[Go SSA]
 C --> D[TinyGo lowering]
 D --> E[LLVM IR]
 E --> F[Init evaluation and whole program transformations]
 F --> G[LLVM optimization]
 G --> H[Instruction selection and register allocation]
 H --> I[Object code]
 I --> J[Link runtime and startup]
 J --> K[Executable or firmware conversion]
```
これは説明用の概念図。初期化評価や最適化の詳細順序は版依存であり、公式Pipelineと該当タグのbuilder/compiler/transform/interp実装を照合する。
命令選択はIRをCPU命令へ写像し、レジスタ割当ては仮想値を物理レジスタへ配置する。足りなければspillが生じる。命令スケジューリングは依存関係を守って順序を調整する。
オブジェクトの未解決アドレスは再配置（Relocation）として残り、リンカがランタイムと起動処理を結合する。target tripleはCPU/OS/ABIの基礎、CPU featureは拡張命令、data layoutはサイズ・アラインメントを定める。CPU名だけでABIは決まらない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
