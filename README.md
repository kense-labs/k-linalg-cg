# k-linalg-cg

K1611 · 共轭梯度迭代 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对称正定线性系统共轭梯度法（Conjugate Gradient）求解器，检验迭代上限、容差与正定方向。

## 架构与安装

根门面 [`linalg_cg.k`](linalg_cg.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_cg;`：

```sh
k add kense-labs/k-linalg-cg --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_cg.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：阶数 0..6、最大迭代数与正定/非正定系统共 32 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
