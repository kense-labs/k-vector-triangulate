# k-vector-triangulate

K1453 · 平面三角剖分 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 简单多边形三角剖分与鞋带面积计算器，验证顶点数 >= 3 且非共线退化，输出精确 n-2 三角形数与二倍有向面积。

## 架构与安装

根门面 [`vector_triangulate.k`](vector_triangulate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_triangulate;`：

```sh
k add kense-labs/k-vector-triangulate --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_triangulate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：顶点数(2..6)与共线/正常多边形共 24 组三角剖分验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
