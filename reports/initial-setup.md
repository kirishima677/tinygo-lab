# TinyGo Lab 初期構築報告

## 1. 作業概要

対象はtinygo-lab。作業日2026-11-28（Asia/Tokyo）。Markdown技術資料と独立サンプル、実験、自動化を整備した。既存ファイルは.gitignoreのみで、元内容を保持して追記した。初期履歴1ddff79を変更していない。
環境で検証可能な初期基盤を構築したが、下記のFAIL/SKIPを完了扱いにはしない。Office文書は作成していない。

## 2. 開発環境

macOS 26.6.2、Apple Silicon arm64、Go 1.27.3、TinyGo 0.44.0、内部LLVM 22.1.4、外部LLVM 23.1.6、Apple clang 21.0.0、Bash 3.2.57。詳細は[環境調査](environment/initial-environment.md)。

## 3. ディレクトリ

docs、examples、devices、targets、experiments、benchmarks、scripts、reports、templates、buildを作成。機種ごとのgpio/uart/spi/i2c/timerは目的と状態をREADMEに記録した。

## 4. 作成ファイル

[ファイル一覧](file-inventory.md)を参照。README、AGENTS、go.mod、Makefile、EditorConfig、補助スクリプトと資料を追加。既存.gitignoreへbuild等を追記し、意図的なフィクスチャを管理可能にするため拡張子の全面除外は追加していない。

## 5. 技術資料

[資料索引](../docs/README.md)に22章と用語集、一次資料一覧を整備。IR、アセンブリ、ELFに加えてメモリ、ABI、起動、MMIO、DWARFを扱う。公式説明、ローカルソース確認、実測、理論、未検証を区別する。参考URL22件の到達を確認した（Pythonで21件200、Raspberry Piの403はWebツールで内容確認）。

## 6. サンプルと実験

13サンプルすべてをTinyGoホストで実行。標準Goの基本パッケージをmake testで検証し、CGo/CPU固有例は個別実行した。主要5実験（最適化、境界、脱出、配置、CPU比較）を実装しホスト実行した。残り7実験は指示通り計画書とし、コードはNOT IMPLEMENTEDと明記した。
Pico 2のGPIO/LEDとUART0はクロスビルドのみ。その他の機種の周辺機器コードは意図的に未実装。ベンチマーク用カーネルとC/Go/TinyGoの同等出力を検証したが速度は測っていない。

## 7. Makefile

help/doctor/targets/info/build/run/test/ir/bitcode/asm/disasm/symbols/size/sections/headers/allocs/compare-opt/metrics/all/flash/monitor/cleanを提供する。変数でターゲット、最適化、パッケージ、GC、scheduler、panic、出力先、解析ツールを変更できる。
既定はホストの整数演算。出力は設定ごとに分離し、内容ハッシュによる再ビルド判定、並列依存、明示的な失敗コードを用いる。cleanはリポジトリ内buildだけを削除する。allは書込みを行わず、flashには確認変数が必要。

## 8. 補助スクリプト

doctorは必須/任意ツールを区別しHomebrew LLVMを解決。buildはコマンド、版、ターゲット設定、時間、終了コードを記録し、一時生成後に成果物を公開する。disassembleはELF/Mach-O/WASMを識別し、Xtensaツールを別選択。compare-optは全設定を試して容量と成功/失敗を集計。metricsはセクション・シンボル・環境を収集する。Bash 3.2の構文と実行権限、空白を含む出力パスを確認した。

## 9. 検証結果

最終チェック単位で **PASS 57件 / FAIL 2件 / SKIP 6件**。件数は下表の各行を1件とする。期待通りのエラーや書込み拒否の検証はPASS。初回ログもbuild/validation/results.jsonに残し、修正・回避後は最終結果に集約した。FAILは正常なビルドの成功と相殺しない。

| チェック | 状態 | 終了コード | コマンド |
|---|---|---|---|
| go-tests | PASS | 0 | `make test` |
| host-analysis | PASS | 0 | `make -j4 all` |
| pico2-analysis | PASS | 0 | `make -j4 all TARGET=pico2` |
| cross-pico | PASS | 0 | `make build TARGET=pico` |
| cross-esp32s3-generic | PASS | 0 | `make build TARGET=esp32s3-generic` |
| cross-esp32c3-generic | PASS | 0 | `make build TARGET=esp32c3-generic` |
| cross-arduino | PASS | 0 | `make build TARGET=arduino` |
| cross-wasm | PASS | 0 | `make build TARGET=wasm` |
| cross-wasip1 | PASS | 0 | `make build TARGET=wasip1` |
| tinygo-01-hello | PASS | 0 | `make run PKG=./examples/01-hello` |
| tinygo-02-arithmetic | PASS | 0 | `make run PKG=./examples/02-arithmetic` |
| tinygo-03-bitwise | PASS | 0 | `make run PKG=./examples/03-bitwise` |
| tinygo-04-control-flow | PASS | 0 | `make run PKG=./examples/04-control-flow` |
| tinygo-05-arrays | PASS | 0 | `make run PKG=./examples/05-arrays` |
| tinygo-06-structs | PASS | 0 | `make run PKG=./examples/06-structs` |
| tinygo-07-pointers | PASS | 0 | `make run PKG=./examples/07-pointers` |
| tinygo-08-interfaces | PASS | 0 | `make run PKG=./examples/08-interfaces` |
| tinygo-09-generics | PASS | 0 | `make run PKG=./examples/09-generics` |
| tinygo-10-heap | PASS | 0 | `make run PKG=./examples/10-heap` |
| tinygo-11-goroutines | PASS | 0 | `make run PKG=./examples/11-goroutines` |
| go-12-cgo | PASS | 0 | `SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk go run ./examples/12-cgo` |
| tinygo-12-cgo | PASS | 0 | `make run PKG=./examples/12-cgo` |
| go-13-inline-assembly | PASS | 0 | `SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk go run ./examples/13-inline-assembly` |
| tinygo-13-inline-assembly | PASS | 0 | `make run PKG=./examples/13-inline-assembly` |
| pico2-led | PASS | 0 | `make build TARGET=pico2 PKG=./devices/pico2/gpio` |
| pico2-uart | PASS | 0 | `make build TARGET=pico2 PKG=./devices/pico2/uart` |
| optimization | PASS | 0 | `make compare-opt TARGET=pico2` |
| allocations | PASS | 0 | `make allocs PKG=./experiments/escape-analysis` |
| gc-none | PASS | 0 | `make build GC=none` |
| clang | PASS | 0 | `clang -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -O2 benchmarks/c-vs-tinygo/arithmetic.c -o build/validation/c-fixed && test "$(build/validation/c-fixed)" = 296` |
| symbol-disassembly | PASS | 0 | `/opt/homebrew/opt/llvm/bin/llvm-nm build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.elf \| /usr/bin/grep -q ' main.multiply$' && /opt/homebrew/opt/llvm/bin/llvm-objdump --disassemble-symbols=main.multiply build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.elf` |
| bitcode-roundtrip | FAIL | 1 | `/opt/homebrew/opt/llvm/bin/llvm-dis build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.bc -o build/validation/roundtrip.ll && /opt/homebrew/opt/llvm/bin/llvm-as build/validation/roundtrip.ll -o build/validation/roundtrip.bc` |
| llvm-opt | PASS | 0 | `/opt/homebrew/opt/llvm/bin/opt -passes='default<O1>' -S build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.ll -o build/validation/optimized.ll` |
| dwarf | FAIL | 1 | `/opt/homebrew/opt/llvm/bin/llvm-dwarfdump --verify build/examples/02-arithmetic/pico2/O2/gc-default_scheduler-default_panic-default/main.elf` |
| shell-syntax | PASS | 0 | `for f in scripts/*.sh; do /bin/bash -n "$f" \|\| exit; done` |
| gofmt | PASS | 0 | `test -z "$(gofmt -l examples experiments devices benchmarks)"` |
| executable-scripts | PASS | 0 | `for f in scripts/*.sh; do test -x "$f" \|\| exit; done` |
| help-scripts | PASS | 0 | `for f in doctor build disassemble compare-opt collect-metrics; do scripts/$f.sh --help \|\| exit; done` |
| script-space-path | PASS | 0 | `TARGET=pico2 ./scripts/build.sh 'build/validation/path with spaces/main.elf'` |
| missing-target-fails | PASS | 0 | `if make build TARGET=nonexistent-tinygo-lab-validation; then exit 1; else echo expected-failure; fi` |
| flash-guard | PASS | 0 | `if make flash TARGET=pico2; then exit 1; else echo expected-refusal; fi` |
| format-guard | PASS | 0 | `printf 'not a firmware' > build/validation/fake.uf2; if scripts/disassemble.sh build/validation/fake.uf2; then exit 1; else echo expected-refusal; fi` |
| repeat-build | PASS | 0 | `make build TARGET=pico2` |
| objdump-options | PASS | 0 | `/opt/homebrew/opt/llvm/bin/llvm-objdump --help > build/validation/objdump-help.txt && python3 -c "from pathlib import Path; s=Path('build/validation/objdump-help.txt').read_text(); assert all(x in s for x in ['--no-show-raw-insn','--disassemble-symbols','--start-address','--stop-address','--source','--line-numbers','--reloc'])"` |
| experiment-bounds-check | PASS | 0 | `make run PKG=./experiments/bounds-check` |
| experiment-escape-analysis | PASS | 0 | `make run PKG=./experiments/escape-analysis` |
| experiment-memory-layout | PASS | 0 | `make run PKG=./experiments/memory-layout` |
| experiment-compiler-optimization | PASS | 0 | `make run PKG=./experiments/compiler-optimization` |
| experiment-cross-architecture | PASS | 0 | `make run PKG=./experiments/cross-architecture` |
| bounds-ir | PASS | 0 | `make ir disasm TARGET=pico2 PKG=./experiments/bounds-check` |
| escape-allocations | PASS | 0 | `make allocs PKG=./experiments/escape-analysis` |
| go-escape | PASS | 0 | `go build -gcflags="-m=2" -o build/validation/escape-go ./experiments/escape-analysis` |
| benchmark-tests | PASS | 0 | `go test ./benchmarks/...` |
| benchmark-equivalence | PASS | 0 | `clang -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -O2 benchmarks/c-vs-tinygo/workloads.c -o build/validation/c-workloads && build/validation/c-workloads > build/validation/c-output.txt && go run ./benchmarks/c-vs-tinygo/go > build/validation/go-output.txt && tinygo run ./benchmarks/c-vs-tinygo/go > build/validation/tinygo-output.txt && diff -u build/validation/c-output.txt build/validation/go-output.txt && diff -u build/validation/c-output.txt build/validation/tinygo-output.txt` |
| go-final-tests | PASS | 0 | `make test` |
| markdown-links | PASS | 0 | `Static audit: 534 relative links checked; errors=[]` |
| build-ignored | PASS | 0 | `Static audit: build ignored; no tracked build files` |
| required-structure | PASS | 0 | `Static audit: 22 chapters / 13 examples` |
| original-history | PASS | 0 | `Static audit: original HEAD preserved before requested commit` |

| 未実施項目 | 状態 | 理由 |
|---|---|---|
| 実機動作・周辺機器 | SKIP | 書込み禁止と実機未接続。ビルド成功とは別。 |
| SWD/JTAGデバッグ | SKIP | プローブと実機を使用していない。 |
| WASMのWAT・検証・実行 | SKIP | WABTと対応ランタイム未導入。 |
| Xtensa逆アセンブル | SKIP | 外部LLVMにXtensaなし。Espressif objdump未導入。 |
| Pico 2 RISC-V | SKIP | 導入版で専用の対応ターゲットを確認できていない。 |
| 実行速度・電力の統計測定 | SKIP | 初期基盤のみ。測定環境と実機条件を揃えた反復試験が必要。 |

## 10. LLVM IR

ホストとPico 2の.ll/.bc生成、外部optのO1処理はPASS。bitcode→llvm-dis→llvm-asの往復はsummaryのllvm.returnaddress未定義でFAIL。生成されたbitcode自体を壊れていると断定せず、同じLLVM版での追試が必要。

## 11. アセンブリとバイナリ解析

ホストMach-OとPico 2 ELFの逆アセンブル、ソース行付き出力、ヘッダ、セクション、シンボル、サイズ取得、外部llcの.s生成はPASS。main.multiplyの実在も確認した。[実測命令](compiler/initial-analysis.md)を参照。
外部LLVMによるPico 2のDWARF検査は範囲の包含・重複エラーでFAIL。Mach-Oのnmサイズ0はツール制約で、関数容量として採用しない。

## 12. クロスコンパイル

pico、pico2（ARM Cortex-M33）、esp32s3-generic、esp32c3-generic、arduino、wasm、wasip1の全7ターゲットでビルドPASS。pico2のGPIOとUARTもビルドPASS。ビルド確認は実機動作・正しい製品ピン配置・周辺機器対応を保証しない。

## 13. 発生した問題と対処

- 通常PATHにLLVMツールなし: Homebrew prefixを検出して解析ツールを解決した。
- 既定MacOSX27.0 SDKとリンカの不整合: CGoとClangのリンクに失敗。既存26.5 SDKをプロセス単位で指定するとPASS。全体設定は変更していない。
- noinline関数が定数伝播で消失: TinyGoでvolatile、標準Goでatomic入力を使い、実際のシンボル存在を確認するよう修正した。objdumpは存在しないシンボルでも終了0となるため終了コードだけを成功根拠にしない。
- Cプリアンブル内のインラインアセンブリが未解決: 宣言と実装を分離した外部C関数へ変更しPASS。
- bitcode往復とDWARF検査: 原因の断定・不都合な情報の削除はせず、FAILとして保持した。
- 作業途中に利用上限で自動承認レビューが実行できず停止。ユーザーのリセット後に未実行処理を再実行した。

## 14. 制約と未検証

実機書込み、設定変更、パッケージ導入は未実施。WABT、Espressif objdump、OpenOCDが不足。ボードの実機・プローブは利用していない。Cardputer-Adv専用定義は一覧に存在せず、汎用S3ビルドを製品対応と扱わない。PSRAM/SRAMの製品仕様照合、専用ドライバ、無線・TLS・日本語表示は未検証。

## 15. 指示書からの調整

- 特定マシン依存のパスをMakefile/スクリプトに固定せず、SDK回避例のみ環境資料に記載。
- macOSホスト出力を.machoとしてELF専用readelfから分離。
- build全体を除外し、学習用バイナリを将来追跡できるよう包括的な拡張子ignoreは追加しなかった。
- サンプルCをGoのみのパッケージから分離し、標準Goの検証範囲を明示した。
- 初期指示ではcommit禁止だったが、その後ユーザーから明示的なcommit指示を受けた。pushは実行しない。

## 16. 次の作業

1. 内部LLVMと同じ版の解析ツールを用意し、bitcodeとDWARFの失敗を切り分ける。
2. WABTとEspressif解析ツールを必要に応じてユーザーが導入する。
3. Pico 2でLED/UARTを配線・電源確認後に実機検証する。
4. Cardputer-Advの基板リビジョン、SRAM/PSRAMと専用デバイス制御を照合する。
5. 実行時間・メモリ・電力の反復測定を別レポートとして追加する。

## 後続調査

[LLVM版比較とDWARF切り分け](compiler/llvm-compatibility.md)を追加した。導入済みLLVM 22.1.8でbitcode往復変換に成功。リンク前.oは両版のDWARF検査に成功し、リンク済みELFの失敗は両版で再現した。当初の結果は履歴として保持する。
