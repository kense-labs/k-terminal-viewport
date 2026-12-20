# k-terminal-viewport

K1251 · 滚动视窗 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端滚动视窗控制器，计算最大可滚动顶行、钳制目标行号并给出底端贴底（follow）标记。

## 架构与安装

根门面 [`terminal_viewport.k`](terminal_viewport.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_viewport;`：

```sh
k add kense-labs/k-terminal-viewport --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_viewport.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总内容行数、视窗高度与目标顶行共 48 组终端视窗滚动验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
