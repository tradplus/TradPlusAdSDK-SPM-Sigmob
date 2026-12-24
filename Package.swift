// swift-tools-version:5.7
import PackageDescription

// Sigmob 5.2.0's upstream Package.swift references an undeclared package.
// Use its official WindSDK binary and the official WindFoundation package directly.
let package = Package(
    name: "TradPlusSigmobAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "TradPlusSigmobAdapter", targets: ["TradPlusSigmobAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git", .upToNextMinor(from: "15.21.0")),
        .package(url: "https://github.com/sigmob-sdk/sigmob-common-ios-spm.git", exact: "1.13.7"),
    ],
    targets: [
        .target(
            name: "TradPlusSigmobAdapter",
            dependencies: [
                .target(name: "TPSigmobAdapter"),
                .target(name: "WindSDK"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "WindFoundation", package: "sigmob-common-ios-spm"),
            ],
            path: ".",
            sources: ["Sources/TradPlusSigmobAdapter/TradPlusSigmobAdapter.swift"],
            linkerSettings: [
                .linkedFramework("ImageIO"),
                .linkedFramework("CFNetwork"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("AdSupport"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("StoreKit"),
                .linkedFramework("SafariServices"),
                .linkedFramework("WebKit"),
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
                .linkedLibrary("c++"),
                .linkedLibrary("z"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("objc"),
            ]
        ),
        .binaryTarget(
            name: "TPSigmobAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Sigmob/releases/download/15.21.0/TPSigmobAdapter-15.21.0.xcframework.zip",
            checksum: "a5137cfecfa270cf7793d86470b9972a84194ed7707fca3ea50c4fcb31653a95"
        ),
        .binaryTarget(
            name: "WindSDK",
            url: "https://sdkres.sigmob.cn/wind/ios/5.2.0_54b915fa17309ac957bab5b3d6a3ea27/WindSDK_5.2.0_20261015.zip",
            checksum: "57b3f6a5ec4e433495b722951ae69b60919bd2b3ef4a74de0823390caef229f9"
        ),
    ]
)
