# k-industry-opcua

K1842 · 工业节点读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OPC UA 工业测点节点读取，严格校验命名空间索引、节点 ID 与 StatusCode 质量码，坏质量或缺测读数绝不返回零值。

## 架构与安装

根门面 [`industry_opcua.k`](industry_opcua.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_opcua;`：

```sh
k add kense-labs/k-industry-opcua --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_opcua.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：命名空间、节点 ID 与 Good/Uncertain/Bad 状态码共 24 组 OPC UA 节点读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
