// swift-tools-version:5.9
// Dedicated ToBid RC repository. Numeric tags here are not production releases.
// QA topology: resolve the three core SDKs as separate Swift packages.
// ToBid 5.11.0-rc.1; cn core retains the existing merged Sigmob adapter.
// Official channel packages own their internal support targets and resources.
// ToBid support targets compose products; they do not repair vendor resource packaging.
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"]),
        .library(name: "PTGAdapterOnly", targets: ["ToBidPTGAdapterSupport"]),
        .library(name: "PTGAdapter", targets: ["ToBidPTGIntegration"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.1"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.1"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/qa/5.11.0-rc.1/3a7d06f3ddd757b1/WindMillSDK.xcframework.zip", checksum: "49453bcbb67092c20195e4a08d6d8fe41805244586ce14534f8109934bbb122a"),
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/qa/5.11.0-rc.1/3a7d06f3ddd757b1/WindMillPTGAdapter.xcframework.zip", checksum: "74a317b9f154fcc0493bdf795a89db4c464d39765200751475cfaf8129169e49"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindFoundation", package: "windfoundation-spm"),
            .product(name: "WindSDK", package: "windsdk-spm")
        ],
                linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")]),
        .target(name: "ToBidPTGAdapterSupport", dependencies: ["ToBidCoreSupport", "WindMillPTGAdapter"]),
        .target(name: "ToBidPTGIntegration", dependencies: [
            "ToBidPTGAdapterSupport", .product(name: "PTGAdFramework", package: "ptgad-sdk")])
    ]
)
