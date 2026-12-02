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
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.3"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.3")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/708e4a3a996747c4b4a515805c6ddfa640020933de836ce872408feb8592d4de/WindMillSDK.xcframework.zip", checksum: "708e4a3a996747c4b4a515805c6ddfa640020933de836ce872408feb8592d4de"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindFoundation", package: "windfoundation-spm"),
            .product(name: "WindSDK", package: "windsdk-spm")
        ],
                linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
