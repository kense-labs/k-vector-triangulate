# 有限域契约验证

- 实现提交 `0c1180445c1d18368df90c3d6980452f76dd8ae4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 简单多边形三角剖分与鞋带面积计算器，验证顶点数 >= 3 且非共线退化，输出精确 n-2 三角形数与二倍有向面积。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 2 个，为假的有 6 个。
- 输入边界为顶点数(2..6)与共线/正常多边形共 24 组三角剖分验证。
- 契约文件 SHA-256 为 `4c450c8a1f263b7a66d6463ba962e1b08a9e77632879a7760ce0ba6eaa4e6235`。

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

在临时副本把 `    if a2 == 0 {` 改为 `    if a2 < 0 {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
