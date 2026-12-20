# k-web-csrf

K0448 · 请求来源校验 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Web CSRF 同步令牌与同源校验：安全方法放行、变更方法强制同源与常时间双提交令牌比对及有效期检查。

## 架构与安装

根门面 [`web_csrf.k`](web_csrf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_csrf;`：

```sh
k add kense-labs/k-web-csrf --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_csrf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：GET/POST/PUT 方法、同源/跨源、匹配/篡改令牌与过期时刻组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
