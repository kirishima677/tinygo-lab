# MMIOとvolatile

MMIO（Memory-mapped I/O）はアドレス空間に周辺機器レジスタを置く。専用I/O命令を使うport-mapped I/Oとは異なる。通常のRAMと違い、読み書きがハードウェアの動作や状態変化を起こす。
`x = x | mask`というread-modify-writeは、割込みやDMAとの競合で更新を失うことがある。W1C（Write one to clear）は1を書いたビットを消し、read-to-clearは読取り自体で状態を消す。普通のビット設定関数を無条件に使わない。
volatile accessは最適化によるアクセス削除・統合を制約するが、原子性、排他、CPU間順序を保証するものではない。compiler barrierはコンパイラの移動、memory barrierはCPU/バスの順序を対象とする。atomicも周辺機器レジスタへの適用可否を確認する。
TinyGoのruntime/volatileは副作用を持つアクセス、machineはボード・周辺機器抽象、deviceはレジスタ定義を担う。アドレスや予約ビットを推測せず、データシートのアクセス幅・順序・リセット値を参照する。初期構築では任意アドレスへの書込み例を実行しない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
