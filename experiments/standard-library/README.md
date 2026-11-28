# standard-library

状態: 実験コードはNOT IMPLEMENTED。

目的・手順: fmt、net、crypto、osを小さい独立パッケージに分け、ビルド可否と実際の機能を分ける。
仮説: CPUと最適化で費用が変化する。
評価: 同一入力の出力を確認した後、IR・逆アセンブリ・メモリ・時間を測る。各条件を最低30回測り中央値と分散を報告する。

[記録テンプレート](../../templates/experiment.md)を使用し、失敗も保存する。
