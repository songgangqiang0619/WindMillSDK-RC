// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/sigmob-adsdk-ios-spm.git", exact: "5.2.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/5eb7223c82a8b456b30257878e65dee9000e6426481ec870804df0b73f8d9495/WindMillSDK.xcframework.zip", checksum: "5eb7223c82a8b456b30257878e65dee9000e6426481ec870804df0b73f8d9495"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindSDK", package: "sigmob-adsdk-ios-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
