# ToBid iOS SPM — RC 验收通道

这是 ToBid 国内版的 RC 入口。此仓的数字版本 tag 不代表生产发布；正式渠道使用另一个仓库 `WindMillSDK-spm`。

在 Xcode 添加一次 `https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git`，依赖规则选 **Exact Version**，填 `5.11.0`。SwiftPM 自动解析 `WindMillSDK`、`WindFoundation`、`WindSDK` 三个 Core 包。无需手工添加后两个包，或同时添加 RC 与正式入口。

App target 按需选择一个产品：

- `ToBidSDK`：Core 三件套（含现有 Sigmob 适配器），不链接 PTG。
- `PTGAdapter`：Core + ToBid PTG 适配器 + 官方 PTG `3.0.27` 及其资源，不用再选 `ToBidSDK`。
- `PTGAdapterOnly`：Core + ToBid PTG 适配器，官方 SDK 由宿主自行集成。

宿主保留 `$(inherited) -ObjC`，模块名为 `WindMillSDK`。PTG 适配器只有 iOS arm64 真机切片。仅选择 Core 时，官方 PTG 可能出现在解析列表，但不会链接进 App。四个 RC 二进制 ZIP 复用现有 CDN 与 SHA-256，详见 `ArtifactChecksums.json`。

每个已发布 tag 都固定不动。RC 验收通过后，正式包由独立入口发布；切换渠道时更换 URL，不要同时接入两个入口。
