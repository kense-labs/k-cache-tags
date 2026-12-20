# 有限域契约验证

- 实现提交 `e330075aff65fcf512fb247de6680b11a30321f1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为标签化缓存精准失效引擎，按标签位掩码批量逐出携带目标标签的条目，完整保留未关联条目。
- [独立判据及枚举](model.k) 生成 52 个观察值，期望为真的有 48 个，为假的有 4 个。
- 输入边界为标签编号 -1..3 与 3 条目不同标签掩码组合共 40 组标签失效。
- 契约文件 SHA-256 为 `12536eebed9d7f428eac2f321f1ca14b30f38bc6ca8937b01c8baacc364ca462`。

## 结果

```text
states: 103 generated, 52 distinct, 0 left on queue, depth 2
actions (times enabled): Done=51 Evaluate=51
VERDICT: PASS
states: 105 generated, 53 distinct, 0 left on queue, depth 2
actions (times enabled): Done=52 Evaluate=52
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if c.live[i] && cache_tags_core::has_tag(c.tags[i], tag_id) {` 改为 `        if c.live[i] && !cache_tags_core::has_tag(c.tags[i], tag_id) {` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
