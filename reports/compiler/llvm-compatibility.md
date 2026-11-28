# LLVM互換性とDWARFの追加調査

## 目的と環境

初期検証で残ったbitcode往復変換とDWARF検査を切り分ける。入力はexamples/02-arithmetic、TARGET=pico2、GC/scheduler/panicは既定。OSはmacOS 26.6.2 arm64。以下は実測の実行日時とコンパイラ版。

```text
2026-11-29T00:03:19+0900
tinygo version 0.44.0 darwin/arm64 (using go version go1.27.3 and LLVM version 22.1.4)
go version go1.27.3 darwin/arm64

```

以前の調査は通常Homebrew prefixのLLVM 23.1.6を使っていた。追加調査では既に導入されているllvm@22（22.1.8）を発見した。追加インストールやシステム設定変更、実機書込みはしていない。内部LLVM 22.1.4とメジャー版は同じだが、完全な同一版ではない。

## 結果

- 元の.bc → llvm-dis → llvm-asの往復はLLVM 22.1.8でPASS、23.1.6でFAIL。
- TinyGoが直接出力した.ll → llvm-asは両版でPASS。
- TinyGoのリンク前.oはO0/O2とも両版でDWARF検査PASS。
- TinyGoのリンク済みELFはO0/O2とも両版でDWARF検査FAIL。
- Clangの-g -O2単体オブジェクトは両版でDWARF検査PASS。

したがって、今回のbitcode往復変換は導入済みLLVM 22の選択で解消した。一方DWARF検査はメジャー版を揃えても解消しない。「LLVMの版差だけがすべての原因」とは言えない。
往復の正常終了はバイト一致、最適化後の意味の同値性、実機動作を保証しない。

## 比較マトリクス

下表は診断コマンドの実終了コードで、非ゼロはFAILとして保持する。既知エラーを期待して再現した項目でも、診断自体の結果をPASSに読み替えない。

| チェック | 結果 | 終了コード | コマンド |
|---|---|---|---|
| version-22 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-dis --version` |
| decode-22 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-dis build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.bc -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm22.ll` |
| roundtrip-22 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-as /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm22.ll -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm22.bc` |
| assemble-text-22 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-as build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.ll -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm22-from-text.bc` |
| dwarf-22-O0 | FAIL | 1 | `/opt/homebrew/opt/llvm@22/bin/llvm-dwarfdump --verify build/examples/02-arithmetic/pico2/O0/gc-default_scheduler-default_panic-default/main.elf` |
| dwarf-22-O2 | FAIL | 1 | `/opt/homebrew/opt/llvm@22/bin/llvm-dwarfdump --verify build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.elf` |
| version-23 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-dis --version` |
| decode-23 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-dis build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.bc -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm23.ll` |
| roundtrip-23 | FAIL | 1 | `/opt/homebrew/opt/llvm@23/bin/llvm-as /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm23.ll -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm23.bc` |
| assemble-text-23 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-as build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.ll -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/llvm23-from-text.bc` |
| dwarf-23-O0 | FAIL | 1 | `/opt/homebrew/opt/llvm@23/bin/llvm-dwarfdump --verify build/examples/02-arithmetic/pico2/O0/gc-default_scheduler-default_panic-default/main.elf` |
| dwarf-23-O2 | FAIL | 1 | `/opt/homebrew/opt/llvm@23/bin/llvm-dwarfdump --verify build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.elf` |
| clang-object | PASS | 0 | `clang -g -O2 -c benchmarks/c-vs-tinygo/arithmetic.c -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/clang.o` |
| clang-dwarf-22 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/clang.o` |
| clang-dwarf-23 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/clang.o` |
| object-O0 | PASS | 0 | `tinygo build -target=pico2 -opt=0 -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O0.o ./examples/02-arithmetic` |
| object-dwarf-22-O0 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O0.o` |
| object-dwarf-23-O0 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O0.o` |
| object-O2 | PASS | 0 | `tinygo build -target=pico2 -opt=2 -o /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O2.o ./examples/02-arithmetic` |
| object-dwarf-22-O2 | PASS | 0 | `/opt/homebrew/opt/llvm@22/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O2.o` |
| object-dwarf-23-O2 | PASS | 0 | `/opt/homebrew/opt/llvm@23/bin/llvm-dwarfdump --verify /Users/nishiokahiroki/code/tinygo-lab/build/followup/tinygo-O2.o` |

マトリクス: PASS 16件 / FAIL 5件。元の.ll/.bcとELFは初期検証の生成物を使用し、.oは今回同じソースから生成した。

## 再現コマンド

```bash
# リポジトリルートから実行。現在は内部LLVMと同じメジャーの導入済みLLVMを優先する。
make roundtrip TARGET=pico2
make verify-debug TARGET=pico2

# 明示的に版を指定して対照とする。
LLVM_BIN="$(brew --prefix llvm@22)/bin" make roundtrip TARGET=pico2
LLVM_BIN="$(brew --prefix llvm@23)/bin" make roundtrip TARGET=pico2

# ローカルtinygo help buildで.o出力の意味を確認してから実施した。
mkdir -p build/followup
tinygo build -target=pico2 -opt=2 -o build/followup/tinygo-O2.o ./examples/02-arithmetic
"$(brew --prefix llvm@22)/bin/llvm-dwarfdump" --verify build/followup/tinygo-O2.o
```

opt=0の対照も同様に別ファイルへ生成する。make verify-debugは非ゼロで終了するのが今回の実測結果。検査を無効にしたり、デバッグ情報を削ったりして成功扱いにはしていない。

## DWARFで分かった範囲

O2のELFでは両版とも以下を報告した。

```text
DIE address ranges are not contained by parent ranges occurred 111 time(s).
DIEs have overlapping address ranges occurred 85 time(s).
```

O0のELFでも包含77件、重複75件を報告した。出力には0/1付近の空範囲とlow_pc=0のエントリが見られる。導入済みtargets/cortex-m.jsonには--gc-sectionsと--emit-relocsが設定されていることをソースで確認した。

**仮説**: リンクで除去されたコードと残存デバッグ情報の扱い、または追加リンクされるC/アセンブリライブラリの情報が関係している可能性がある。ただし、リンク前Goオブジェクトと最終ELFはデバッグ情報の収録範囲が同じではない。これだけでリンカ単独のバグ、TinyGo単独のバグと断定できない。

次は実際のリンク入力一覧を記録して個々のランタイム/C/アセンブリオブジェクトを検査し、必要なら元のELFを保持したまま別成果物でセクション除去の影響を対照実験する。実機でのデバッグ可否は未検証。

## ツール選択の変更

- 明示した実行ファイルパスを最優先する。
- LLVMツールにLLVM_BINを指定したらそのディレクトリを使い、不足時はエラーにする。
- llvm-*、llc、optはTinyGo versionから内部LLVMのメジャー版を読み、導入済みHomebrew llvm@MAJORをPATHより先に調べる。
- 見つからなければPATH、通常のHomebrew LLVMへ従来通りフォールバックする。
- Clangやカスタム名は通常のPATH解決を維持する。メジャー一致だけで互換性を保証しない。

make roundtripはroundtrip-tools.txt、make verify-debugはdwarf-tools.txtとdwarf-verify.logへ選択版と結果を記録する。これらは明示的な診断で、allに含めない。

## 実装の確認

| チェック | 実終了コード | コマンド |
|---|---|---|
| tool-resolution | 0 | `scripts/test-tool-resolution.sh` |
| host-analysis | 0 | `make -j4 all` |
| pico2-analysis | 0 | `make -j4 all TARGET=pico2` |
| default-roundtrip | 0 | `make roundtrip TARGET=pico2` |
| llvm23-roundtrip | 2 | `make roundtrip TARGET=pico2 LLVM_BIN=/opt/homebrew/opt/llvm@23/bin` |
| default-dwarf | 2 | `make verify-debug TARGET=pico2` |
| go-tests | 0 | `make test` |
| shell-syntax | 0 | `for f in scripts/*.sh; do /bin/bash -n "$f" \|\| exit; done` |
| doctor | 0 | `make doctor` |
| invalid-llvm-bin | 2 | `make roundtrip TARGET=pico2 LLVM_BIN=/does-not-exist` |

ツール解決の回帰チェック7ケース、ホスト/Pico 2のall、既定のroundtrip、make test、Bash構文、doctorは成功。LLVM 23を明示したroundtrip、既定verify-debug、存在しないLLVM_BINは非ゼロを確認した。テストは選択順・エラー伝播を確認するため、偽のツールと一時ディレクトリで独立実行する。

生データはbuild/followupに置き、Gitには本レポートと再現コードだけを保存する。初期検証の57 PASS / 2 FAIL / 6 SKIPは当時の記録として変更していない。

## 一次資料と関連資料

- [LLVM Bitcode Format](https://llvm.org/docs/BitCodeFormat.html): bitcodeの構造。今回の特定バージョン間の失敗は本実験の観測であり、資料から一般化しない。
- [llvm-dwarfdump](https://llvm.org/docs/CommandGuide/llvm-dwarfdump.html): verifyの使い方。
- [開発環境・選択方法](../../docs/02-development-environment.md#llvm選択と追加診断)
- [初期解析](initial-analysis.md)
- [初期構築報告](../initial-setup.md)
