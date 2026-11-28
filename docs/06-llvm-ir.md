# LLVM IR

LLVM IRは型付きの中間表現（Intermediate representation）。`.ll`はテキスト、`.bc`はbitcode。機械語のレジスタや命令と一対一ではない。SSAでは値が一度だけ定義され、制御フローの合流にはphiを使う。
```llvm
; 説明用IR。TinyGoの実測出力ではない。
define i32 @choose(i1 %cond, i32 %x) {
entry:
  br i1 %cond, label %yes, label %no
yes:
  %a = add i32 %x, 1
  br label %end
no:
  %b = sub i32 %x, 1
  br label %end
end:
  %v = phi i32 [ %a, %yes ], [ %b, %no ]
  ret i32 %v
}
```
基本ブロック（Basic block）は末尾の分岐/returnまでの直線的な命令列。i8/i32などの整数は符号そのものを型に持たず、sdiv/udivやicmpの述語で解釈を指定する。float/double、opaque pointerのptr、配列・構造体などのaggregateも使う。
allocaは局所記憶領域、load/storeはメモリアクセス、getelementptrはレイアウトに従うアドレス計算であり、それ自体は値をロードしない。add/sub/mul、icmp、br、call、retを追い、llvm.* intrinsic、属性、メタデータを区別する。
```bash
make ir bitcode TARGET=pico2
# 実際のOUT下のパスへ置換する
llvm-dis build/main.bc -o build/main.ll
llvm-as build/main.ll -o build/main.bc
opt -passes='default<O1>' -S build/main.ll -o build/main-opt.ll
llc -filetype=asm build/main-opt.ll -o build/main.s
```
下4行のbuild/mainは説明用のパスで、makeの実出力先は設定ごとに分かれる。先頭のtarget triple/data layout、対象関数の定義、呼出し元、属性を順に読む。外部LLVMでの再最適化はTinyGoの通常パイプラインの再現ではない。版差による属性・intrinsicエラーを記録する。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 読解の手順と互換性の実測

1. main.multiplyを検索し、引数のi32と戻り値i32を確認する。
2. x*8がmulかshlかを調べ、最適化レベル間で比較する。符号なし32bitの下位32bitに対する結果が等しいことを先に確認する。
3. 呼出しが存在するかを調べる。noinlineでも入力が定数なら別の最適化で消え得るため、初期サンプルはvolatileロードへ修正した。
4. IR上の命令と最終逆アセンブリを対照し、バックエンド固有の命令選択を区別する。

LLVM 22.1.4製bitcodeを外部LLVM 23.1.6のllvm-disで読むことは成功したが、そのテキストをllvm-asで再構築するとsummary内のllvm.returnaddress参照が未定義というエラーになった。これは今回の完全なround tripのFAILで、bitcode生成自体の失敗ではない。summaryを削って成功したように記録せず、対応版のLLVMで再検証する。
TinyGoの.llに対する外部optのO1パスは実行できた。正常終了から意味の同値性やTinyGo通常ビルドとの一致までは保証しない。

## bitcode往復変換の追試

`make roundtrip TARGET=pico2`は選択ツールと版をroundtrip-tools.txtに保存する。LLVM 22.1.8では成功、23.1.6では失敗した。元の.llのassembleは両版で成功しており、全IR処理が非互換という結果ではない。[版比較](../reports/compiler/llvm-compatibility.md)と[選択方法](02-development-environment.md#llvm選択と追加診断)を参照。
