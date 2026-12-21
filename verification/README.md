# 有限域契约验证

- 实现提交 `043891fb09622f078588696557ed9852b4b6d29a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 像素矩阵裁剪与填充算子，支持严格边界拒绝、夹紧(clamp)与常量填充策略，核算输出宽高与像素总和。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 4 个，为假的有 12 个。
- 输入边界为原图尺寸、裁剪起点(-1..2)、目标宽高(0..5)与边界策略(0..2)共 48 组裁剪验证。
- 契约文件 SHA-256 为 `5541148dedf7283b18e4f1c7f6e9cbb1b469d8117d1b8511fb80a034dc8d2efb`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.policy == 0 && (req.x < 0 || req.y < 0 || req.x + req.cw > req.src_w || req.y + req.ch > req.src_h) {` 改为 `    if req.policy == 0 && (req.x < 0 || req.y < 0 || req.x + req.cw > req.src_w + 2 || req.y + req.ch > req.src_h) {` 后，第 12 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
