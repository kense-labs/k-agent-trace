# k-agent-trace

K1780 · 调用轨迹回放 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

智能体工具调用轨迹确定性回放校验器，逐事件核对工具标识与参数指纹并精确定位首个分歧步号。

## 架构与安装

根门面 [`agent_trace.k`](agent_trace.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_trace;`：

```sh
k add kense-labs/k-agent-trace --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_trace.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：录制轨迹与回放轨迹长度、一致/分歧步号组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
