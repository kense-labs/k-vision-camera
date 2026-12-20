# 有限域契约验证

- 实现提交 `2b75527473af624b47a2fe9c4bfc31ad42b22b7b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为针孔相机内参投影与标定验证器，校验焦距正性与物点深度 Z > 0 并保证投影坐标随物距按比例缩放。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 4 个，为假的有 5 个。
- 输入边界为焦距 fx/fy、物点深度 Z 与图像视口边界共 24 组状态。
- 契约文件 SHA-256 为 `ae7154eed825526c6295f05ad4d4a7d38d571d95d379b66ae667c06084969159`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if fx <= 0.0 || fy <= 0.0 || z <= 1.0e-9 || img_w < 1 || img_h < 1 {` 改为 `    if fx <= 0.0 || fy <= 0.0 || z <= 1.0e-9 || img_w <= 1 || img_h < 1 {` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
