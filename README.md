# k-cache-tags

K0693 · 标签失效 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

标签化缓存精准失效引擎，按标签位掩码批量逐出携带目标标签的条目，完整保留未关联条目。

## 架构与安装

根门面 [`cache_tags.k`](cache_tags.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_tags;`：

```sh
k add kense-labs/k-cache-tags --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_tags.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：标签编号 -1..3 与 3 条目不同标签掩码组合共 40 组标签失效。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
