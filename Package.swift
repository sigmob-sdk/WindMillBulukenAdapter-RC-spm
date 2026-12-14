// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBulukenAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/WindMillSDK-RC-spm.git", exact: "5.12.0"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/BLKGit-SPM/BLKDeviceTool.git", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/675b3c065f1218a32cd38195717666231722627224210a9eb5c223bd5af329df/WindMillBulukenAdapter.xcframework.zip", checksum: "675b3c065f1218a32cd38195717666231722627224210a9eb5c223bd5af329df"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "AdProfSDK", package: "adprofsdk"),
            .product(name: "BLKDeviceTool", package: "blkdevicetool")
        ])
    ]
)
