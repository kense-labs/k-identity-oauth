# k-identity-oauth

K 语言的授权客户端库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

授权码表单编码、交换并核验 Bearer 令牌及有效期。只用模拟凭据，未支持 PKCE 和撤销。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 使用

```k
import identity_oauth from "kense-labs/k-identity-oauth@main";
```

[实际接口](identity_oauth.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为有效期 0 至 15 秒和已过去 0 至 15 秒，检查拒绝时不输出令牌。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
