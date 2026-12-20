# 有限域契约验证

- 实现提交 `15e0a7c6a2b72a762b3b30ef253a8aed6b6a184a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为RFC 9457 问题详情对象构造与 JSON 序列化器，校验 HTTP 错误状态码(400..599)与非空 type/title，转义引号与控制符。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 5 个，为假的有 11 个。
- 输入边界为状态码 {200,399,400,404,500,599,600} 与空/非空 title 的组合，验证状态边界与序列化输出包含完整 JSON 结构。
- 契约文件 SHA-256 为 `2759016f4492cf3477cdbfad56a558cdfca63042edecea86799ba75a09ba9c88`。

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

在临时副本把 `if status < 400 || status > 599` 改为 `if status < 400 || status >= 599` 后，第 13 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
