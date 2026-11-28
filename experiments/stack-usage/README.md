# stack-usage

状態: 実験コードはNOT IMPLEMENTED。

目的・手順: 再帰、局所配列、goroutineを分けてprint-stacksと実機高水位を比較する。
仮説: CPUと最適化で費用が変化する。
評価: 同一入力の出力を確認した後、IR・逆アセンブリ・メモリ・時間を測る。各条件を最低30回測り中央値と分散を報告する。

[記録テンプレート](../../templates/experiment.md)を使用し、失敗も保存する。
