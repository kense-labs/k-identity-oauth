# 有限域契约验证

- 实现提交 `e9c225053039840c788a5dd3e70a0697cc7bac4a`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为授权码表单编码、交换并核验 Bearer 令牌及有效期。只用模拟凭据，未支持 PKCE 和撤销。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 120 个，为假的有 136 个。
- 输入边界为有效期 0 至 15 秒和已过去 0 至 15 秒，检查拒绝时不输出令牌。
- 契约文件 SHA-256 为 `45bb3bc452be3610710e6fca6515dda617c225b251e6a7a1c01316a99fedff26`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !a || !b || !c || !safe_field(token) || typ != "Bearer" || elapsed < 0 || elapsed >= ttl { return false; }` 改为 `    if !a || !b || !c || !safe_field(token) || typ != "Bearer" || elapsed < 0 || elapsed > ttl { return false; }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
