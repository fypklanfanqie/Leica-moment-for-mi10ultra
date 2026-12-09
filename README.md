# Leica moment for Mi 10 Ultra

小米 10 至尊纪念版（`cas` / Snapdragon 865）的徕卡一瞬社区适配补丁与构建工具，基于 [Leica Instant for haotian R1-e](https://github.com/Arimacose/Leica-Instant-for-haotian)。

## 当前状态

2026-12-09：build11 基线已公开，用户反馈 M9、M3 可以出片，M10R 可以输出但较慢。最新 build13 修复切镜时倍率重置、减少 CPU 临时分配并增加处理计时；静态验收通过，完整真机回归仍在进行。本项目目前为实验版本。

- `patches/smali/`：cas 相机兼容、镜头切换、处理流程与实况照片相关补丁。
- `patches/native/`：M3 Monopan 原生加载桥接源码。
- `cas-cpu/`：CPU / ONNX 处理兼容层及模型校验清单。
- `cas-probe/`：独立相机诊断和 UI 自动化辅助程序。
- `tools/`：DEX 替换、原生补丁、整包内容校验和签名工具。

## 构建

请按 [构建说明](docs/BUILD.md) 准备原始 R1-e APK、受校验的 CPU 模型、Android SDK/NDK 和 Apktool。仓库提供源码补丁；构建需要另行提供匹配哈希的原始 APK 和模型。

```powershell
pwsh -NoProfile -File tools/Build-Probe.ps1
pwsh -NoProfile -File tools/Build-Camera.ps1 -MonopanBridge -OutputName Leica-R1-e-cas-local.apk
```

构建产物和逐项校验报告写入 `dist/`。`-MonopanBridge` 用于包含当前 M3 加载桥接。每个开发者在本机生成自己的签名；使用不同签名不能直接覆盖已有安装。

## 验证与已知问题

构建过程核对原始 APK 哈希、DEX 类清单、未修改类、原生库和模型哈希，并验证 APK 签名及对齐。历史 build11 的输入与源码哈希见 [来源记录](docs/build11-provenance.json)；后续改动由 Git 提交记录区分。

整包静态检查通过不能代替实机验收。最新修改、实测证据和限制见 [build13 说明](docs/BUILD13.md)。后续重点是 M10R 各处理阶段计时、超广角保存闭环，以及切换镜头后的倍率状态。

## 来源与许可

感谢 [Arimacose/Leica-Instant-for-haotian](https://github.com/Arimacose/Leica-Instant-for-haotian)、[Lawrence-Ding-Hare/Xiaomi15Ultra-M9-Camera](https://github.com/Lawrence-Ding-Hare/Xiaomi15Ultra-M9-Camera) 和 [FRTI64/nezha-leica-moment-lsposed](https://github.com/FRTI64/nezha-leica-moment-lsposed) 提供的适配思路与资料。

上游工具的 MIT 许可及原始声明保留在 `Leica-Instant-for-haotian/`。相机补丁中包含对原包字节码和兼容层的修改，不能把完整相机、算法和模型统一标注为 MIT。详细边界见 [LICENSING.md](LICENSING.md)。仓库不提交 APK、算法模型、签名私钥和设备日志。
