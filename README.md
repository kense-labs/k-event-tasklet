# k-event-tasklet

K1092 · 协作调度 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作式微任务（tasklet）调度器，每次仅推进单个就绪任务一个时间片，耗尽预算时让出避免饥饿。

## 架构与安装

根门面 [`event_tasklet.k`](event_tasklet.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import event_tasklet;`：

```sh
k add kense-labs/k-event-tasklet --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](event_tasklet.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：待运行微任务剩余步数 0..4 与单次切片预算 0..3 共 32 组协作推进校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
