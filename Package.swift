// swift-tools-version:5.9
// ToBid RC Core only. Optional channel adapters use separate packages.
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.1"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/qa/5.11.0-rc.1/3a7d06f3ddd757b1/WindMillSDK.xcframework.zip", checksum: "49453bcbb67092c20195e4a08d6d8fe41805244586ce14534f8109934bbb122a"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindFoundation", package: "windfoundation-spm"),
            .product(name: "WindSDK", package: "windsdk-spm")
        ],
                linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
