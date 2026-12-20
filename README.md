# k-geo-dem

K1819 · 高程模型采样 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

数字高程模型 (DEM) 栅格双线性插值采样，支持 0..1000 亚像素分数坐标插值、NODATA (-32768) 空值拒绝与越界检测。

## 架构与安装

根门面 [`geo_dem.k`](geo_dem.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_dem;`：

```sh
k add kense-labs/k-geo-dem --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_dem.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：栅格内角点/中点双线性插值、NODATA 单元与越界采样共 32 组高程采样验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
