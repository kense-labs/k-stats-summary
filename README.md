# k-stats-summary

K1641 · 描述统计 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有限 f64 样本的最值、缺失计数、补偿均值、总体或样本方差及标准差。同号观测先平移，NaN 略去，无穷拒绝。自由度不足返回 undefined 状态并保留旧输出，调用者须检查返回码。未证明浮点下溢或任意数据分布的误差上界。

## 使用与验证

在消费项目运行 `k add kense-labs/k-stats-summary` 和 `k lock`，然后在源码中使用 `import stats_summary;`。

[实现](stats_summary.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

四项取 0、1 或 NaN 的全部 81 个序列，扣除自由度 -1–5。按有效项与一的个数计算独立精确公式，对比误差小于 1e-12 并验证失败状态。固定种子、等值、极大偏置与溢出见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
