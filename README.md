# k-async-semaphore

K 语言的计数信号量库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单调度器计数信号量，使用不复用的票号防止二次释放，非阻塞获取。

## 使用

```k
import async_semaphore from "kense-labs/k-async-semaphore@main";
```

[实际接口](async_semaphore.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为两个许可下的全部 8 步获取与按栈释放序列。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
