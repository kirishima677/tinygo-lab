# 用語集

| 用語 | 説明 | 関連 |
|---|---|---|
| AST | Abstract Syntax Tree: 構文を木構造で表した抽象構文木 | [解説](05-compiler-internals.md) |
| SSA | Static Single Assignment: 各値を一度だけ定義する形式 | [解説](05-compiler-internals.md) |
| IR | Intermediate Representation: コンパイラの中間表現 | [解説](05-compiler-internals.md) |
| LLVM | 最適化とコード生成のためのコンパイラ基盤 | [解説](05-compiler-internals.md) |
| ABI | Application Binary Interface: バイナリ間の呼出し・配置規約 | [解説](19-abi-and-calling-conventions.md) |
| API | Application Programming Interface: ソースから利用する機能の契約 | [解説](19-abi-and-calling-conventions.md) |
| FFI | Foreign Function Interface: 異言語の呼出し境界 | [解説](19-abi-and-calling-conventions.md) |
| ELF | Executable and Linkable Format: オブジェクト・実行ファイル形式 | [解説](08-elf-analysis.md) |
| Mach-O | Mach Object: macOSのオブジェクト・実行形式 | [解説](08-elf-analysis.md) |
| DWARF | 型・ソース位置・変数などを保持するデバッグ形式 | [解説](22-debug-information.md) |
| XIP | Execute In Place: 格納先から直接命令を実行 | [解説](20-linker-and-startup.md) |
| MMIO | Memory-Mapped I/O: メモリアドレスを介する周辺機器アクセス | [解説](21-mmio-and-volatile.md) |
| GC | Garbage Collection: 不要な動的領域の自動回収 | [解説](09-memory-management.md) |
| GC root | 到達可能性探索の起点となる参照 | [解説](09-memory-management.md) |
| Escape Analysis | 脱出解析: 値の寿命と参照の範囲の解析 | [解説](09-memory-management.md) |
| Dead Code Elimination | 利用されないコードの除去 | [解説](05-compiler-internals.md) |
| Constant Folding | 定数式のコンパイル時評価 | [解説](05-compiler-internals.md) |
| Constant Propagation | 既知の値を使用箇所へ伝える最適化 | [解説](05-compiler-internals.md) |
| Inlining | 呼出し元へ関数本体を展開 | [解説](05-compiler-internals.md) |
| LTO | Link Time Optimization: リンク段階を含む最適化 | [解説](05-compiler-internals.md) |
| Register Allocation | 値を物理レジスタへ割り当てる処理 | [解説](05-compiler-internals.md) |
| Instruction Selection | IRからCPU命令を選ぶ処理 | [解説](05-compiler-internals.md) |
| Stack Frame | 関数呼出しの局所変数や保存レジスタの領域 | [解説](19-abi-and-calling-conventions.md) |
| Heap | 動的に確保するメモリ領域 | [解説](09-memory-management.md) |
| Linker | オブジェクトのシンボルを解決して結合する処理系 | [解説](08-elf-analysis.md) |
| Relocation | 配置後の参照アドレス等の補正 | [解説](08-elf-analysis.md) |
| Symbol | 関数・変数などを識別する名前と属性 | [解説](08-elf-analysis.md) |
| VMA | Virtual Memory Address: 実行時の配置アドレス | [解説](08-elf-analysis.md) |
| LMA | Load Memory Address: 初期イメージの格納アドレス | [解説](08-elf-analysis.md) |
| Endianness | 多バイト値のバイト並び順 | [解説](11-cpu-architectures.md) |
| Alignment | 型や命令が要求する配置境界 | [解説](09-memory-management.md) |
| Padding | 配置境界を満たすための隙間 | [解説](09-memory-management.md) |
| Volatile | 副作用のあるアクセスを最適化から守る性質 | [解説](21-mmio-and-volatile.md) |
| Atomic | 分割不能性と指定されたメモリ順序を持つ操作 | [解説](21-mmio-and-volatile.md) |
| Memory Barrier | CPUやバスのメモリアクセス順序を制約する操作 | [解説](21-mmio-and-volatile.md) |
| Compiler Barrier | コンパイラによる命令移動を制約する操作 | [解説](21-mmio-and-volatile.md) |
| RISC | Reduced Instruction Set Computer: 比較的単純な命令体系の設計系統 | [解説](11-cpu-architectures.md) |
| CISC | Complex Instruction Set Computer: 複雑な命令を含む設計系統 | [解説](11-cpu-architectures.md) |
| FPU | Floating Point Unit: 浮動小数点演算器 | [解説](11-cpu-architectures.md) |
| SIMD | Single Instruction Multiple Data: 一命令で複数データを処理 | [解説](11-cpu-architectures.md) |
| JTAG | Joint Test Action Group: テスト・デバッグ接続規格 | [解説](15-hardware-debugging.md) |
| SWD | Serial Wire Debug: Armのデバッグ接続 | [解説](15-hardware-debugging.md) |
| WASM | WebAssembly: 仮想命令形式 | [解説](12-webassembly.md) |
| WASI | WebAssembly System Interface: ホスト機能へのインターフェース | [解説](12-webassembly.md) |
