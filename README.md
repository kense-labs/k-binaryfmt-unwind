# k-binaryfmt-unwind

K1172 · 栈展开信息 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CFI/FDE 栈帧展开器，校验栈指针 8 字节对齐与单调递增 CFA 约束，杜绝无限循环或越出栈顶。

## 架构与安装

根门面 [`binaryfmt_unwind.k`](binaryfmt_unwind.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_unwind;`：

```sh
k add kense-labs/k-binaryfmt-unwind --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_unwind.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前 SP、栈顶上限与 FDE 帧大小组合共 36 组栈展开校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
