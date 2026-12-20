# 有限域契约验证

- 实现提交 `99783e8a1cc657ae570b2249b50291adbcd0d008`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为智能体工具调用轨迹确定性回放校验器，逐事件核对工具标识与参数指纹并精确定位首个分歧步号。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 1 个，为假的有 7 个。
- 输入边界为录制轨迹与回放轨迹长度、一致/分歧步号组合共 24 组状态。
- 契约文件 SHA-256 为 `e8f772619e1e938b529347efc859bae610e900a101ee6e7c5074903fedc780ce`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if rec_tools[i] != act_tools[i] || rec_hashes[i] != act_hashes[i] {` 改为 `    if rec_tools[i] != act_tools[i] {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
