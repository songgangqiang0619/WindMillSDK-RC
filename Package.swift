// swift-tools-version:5.9
// ToBid RC: attach PTGAdapter to the app target only when needed.
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"]),
        .library(name: "PTGAdapter", targets: ["ToBidCorePTGSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.3"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.3"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/708e4a3a996747c4b4a515805c6ddfa640020933de836ce872408feb8592d4de/WindMillSDK.xcframework.zip", checksum: "708e4a3a996747c4b4a515805c6ddfa640020933de836ce872408feb8592d4de"),
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/60b22268e1fa5175e6a4116d15aa458ac52d71f7323e61b0c46535604edb3f3c/WindMillPTGAdapter.xcframework.zip", checksum: "60b22268e1fa5175e6a4116d15aa458ac52d71f7323e61b0c46535604edb3f3c"),
        .target(name: "ToBidCorePTGSupport", dependencies: [
            .target(name: "ToBidCoreSupport"),
            .target(name: "WindMillPTGAdapter"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ]),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindFoundation", package: "windfoundation-spm"),
            .product(name: "WindSDK", package: "windsdk-spm")
        ],
                linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
