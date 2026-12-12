# 有限域契约验证

- 实现提交 `5f12f538ad61af6a232c51274ba2e0a8ba3c6f36`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为环形日志队列，最多 64 项，队首在写完前计入字节预算。单消费者，满时统计拒绝次数。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 136 个，为假的有 120 个。
- 输入边界为0 到 15 字节的二次写入与已有占用、预算组合，检查失败不改变队首。
- 契约文件 SHA-256 为 `9ed64ccafe11bb6e06aad6ed89300cca315e3bf564f18273d76a8257af7a2532`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if q.closed || q.n == 64 || text.len > 255 || text.len > q.limit - q.used { q.dropped += 1; return false; }` 改为 `    if q.closed || q.n == 64 || text.len > 255 || text.len >= q.limit - q.used { q.dropped += 1; return false; }` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
