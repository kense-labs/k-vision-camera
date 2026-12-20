# k-vision-camera

K1782 · 相机标定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

针孔相机内参投影与标定验证器，校验焦距正性与物点深度 Z > 0 并保证投影坐标随物距按比例缩放。

## 架构与安装

根门面 [`vision_camera.k`](vision_camera.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vision_camera;`：

```sh
k add kense-labs/k-vision-camera --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vision_camera.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：焦距 fx/fy、物点深度 Z 与图像视口边界共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
