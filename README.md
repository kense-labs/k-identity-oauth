# k-identity-oauth

K0481 · 授权客户端 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

授权码表单编码、交换并核验 Bearer 令牌及有效期。只用模拟凭据，未支持 PKCE 和撤销。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 架构与安装

公开接口与实现位于 [`identity_oauth.k`](identity_oauth.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import identity_oauth;`：

```sh
k add kense-labs/k-identity-oauth --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](identity_oauth.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：有效期 0 至 15 秒和已过去 0 至 15 秒，检查拒绝时不输出令牌。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
