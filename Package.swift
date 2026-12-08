// swift-tools-version:5.9
// ToBid RC: attach individual adapter products only when needed.
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"]),
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"]),
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"]),
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"]),
        .library(name: "PTGAdapter", targets: ["ToBidCorePTGSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.1"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.11.19"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/songgangqiang0619/WindFoundation-spm.git", exact: "1.13.7-rc.4"),
        .package(url: "https://github.com/songgangqiang0619/WindSDK-spm.git", exact: "5.2.1-rc.4"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/596ee04519c33e561fc7cb4fed47e32619ff5b2dbd5402ce6b7296bf1ccebb11/WindMillMercuryAdapter.xcframework.zip", checksum: "596ee04519c33e561fc7cb4fed47e32619ff5b2dbd5402ce6b7296bf1ccebb11"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "ToBidCoreSupport"),
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ]),
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/78abd386d801086ed53c67263165f2a5d593dd2de0d7a77b1b39ad43cea0967b/WindMillOctopusAdapter.xcframework.zip", checksum: "78abd386d801086ed53c67263165f2a5d593dd2de0d7a77b1b39ad43cea0967b"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "ToBidCoreSupport"),
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ]),
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/7ae5df769e85a5fcf876b570e9c2f6d938e100b456a5a262263b538e4da8f918/WindMillBulukenAdapter.xcframework.zip", checksum: "7ae5df769e85a5fcf876b570e9c2f6d938e100b456a5a262263b538e4da8f918"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "ToBidCoreSupport"),
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "AdProfSDK", package: "adprofsdk")
        ]),
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c/WindMillSDK.xcframework.zip", checksum: "37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c"),
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/c459346c4eac3e4988a21cb2010784070b3c03742061e7a468e67786a56a626e/WindMillPTGAdapter.xcframework.zip", checksum: "c459346c4eac3e4988a21cb2010784070b3c03742061e7a468e67786a56a626e"),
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
