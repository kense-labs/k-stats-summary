# 有限域契约验证

- 实现提交 `78337746b072994023e1c3be2182e29a1beb3404`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有限 f64 样本的最值、缺失计数、补偿均值、总体或样本方差及标准差。同号观测先平移，NaN 略去，无穷拒绝。自由度不足返回 undefined 状态并保留旧输出，调用者须检查返回码。未证明浮点下溢或任意数据分布的误差上界。
- [独立判据及枚举](model.k) 生成 567 个观察值，期望为真的有 216 个，为假的有 351 个。
- 输入边界为四项取 0、1 或 NaN 的全部 81 个序列，扣除自由度 -1–5。按有效项与一的个数计算独立精确公式，对比误差小于 1e-12 并验证失败状态。固定种子、等值、极大偏置与溢出见端到端。
- 契约文件 SHA-256 为 `9836b253d4d88b8eab258e5eb26d2417419d9873162e1a92958137f061eb2233`。

## 结果

```text
states: 1133 generated, 567 distinct, 0 left on queue, depth 2
actions (times enabled): Done=566 Evaluate=566
VERDICT: PASS
states: 1135 generated, 568 distinct, 0 left on queue, depth 2
actions (times enabled): Done=567 Evaluate=567
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `s.count <= ddof` 改为 `s.count <= ddof + 1` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
