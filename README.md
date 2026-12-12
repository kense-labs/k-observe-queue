# k-observe-queue

K 语言的异步日志队列库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

环形日志队列，最多 64 项，队首在写完前计入字节预算。单消费者，满时统计拒绝次数。

## 使用

```k
import observe_queue from "kense-labs/k-observe-queue@main";
```

[实际接口](observe_queue.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 15 字节的二次写入与已有占用、预算组合，检查失败不改变队首。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
