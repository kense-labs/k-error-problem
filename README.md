# k-error-problem

K0078 · 问题详情对象 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 9457 问题详情对象构造与 JSON 序列化器，校验 HTTP 错误状态码(400..599)与非空 type/title，转义引号与控制符。

## 架构与安装

根门面 [`error_problem.k`](error_problem.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_problem;`：

```sh
k add kense-labs/k-error-problem --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_problem.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：状态码 {200,399,400,404,500,599,600} 与空/非空 title 的组合，验证状态边界与序列化输出包含完整 JSON 结构。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
