// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.4"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c/WindMillSDK.xcframework.zip", checksum: "37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindFoundation", package: "windfoundation-spm"),
            .product(name: "WindSDK", package: "windsdk-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
