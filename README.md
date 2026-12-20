# k-pixels-crop

K1422 · 裁剪与填充 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 像素矩阵裁剪与填充算子，支持严格边界拒绝、夹紧(clamp)与常量填充策略，核算输出宽高与像素总和。

## 架构与安装

根门面 [`pixels_crop.k`](pixels_crop.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_crop;`：

```sh
k add kense-labs/k-pixels-crop --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_crop.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：原图尺寸、裁剪起点(-1..2)、目标宽高(0..5)与边界策略(0..2)共 48 组裁剪验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
