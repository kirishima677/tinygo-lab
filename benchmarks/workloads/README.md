# 共通ワークロード

整数sum/mix、float32/64、copy、ASCII、UTF-8 decode、部分列検索のプラットフォーム非依存カーネル。CRC、ストリーミングトークナイザ、確保・キャッシュ測定ハーネスは未実装。

```bash
go test ./benchmarks/workloads
go test -bench=. -count=30 ./benchmarks/workloads
tinygo test -bench=. -count=30 ./benchmarks/workloads
```

出力整合性のテストと速度の測定は別。TinyGo testing対応は実行して確かめる。初期構築で性能値は測定していない。
