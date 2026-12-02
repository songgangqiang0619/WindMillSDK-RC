# ToBid iOS SPM — RC Core

验收仓库版本 `5.11.1`，SDK 二进制仍是 `5.11.0`。本次只调整分包，不是生产发布。保留历史 tag `5.11.0`，该 tag 仍是旧聚合结构。

在 Xcode 添加 `https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git`，选 **Exact Version → 5.11.1**，产品选 `ToBidSDK`。自动解析 `WindMillSDK`、`WindFoundation`、`WindSDK`。Core 不解析或链接 PTG。

需要 PTG 时，额外添加 `https://github.com/songgangqiang0619/WindMillPTGAdapter-RC-spm.git`，选同版本与 `PTGAdapter` 产品。它会自动引入匹配的 Core 及官方 PTG SDK。保留 `$(inherited) -ObjC`，业务模块仍为 `WindMillSDK`。
