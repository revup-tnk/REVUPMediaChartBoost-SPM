// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "REVUPMediaChartBoost",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "REVUPMediaChartBoost",
            targets: ["REVUPMediaChartBoostTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ChartBoost/chartboost-monetization-ios-sdk.git", exact: "9.14.2")
    ],
    targets: [
        .target(
            name: "REVUPMediaChartBoostTarget",
            dependencies: [
                .target(name: "REVUPMediaChartBoost"),
                .product(name: "ChartboostSDK", package: "chartboost-monetization-ios-sdk"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "REVUPMediaChartBoost",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.2.0/REVUPMediaChartBoost.zip",
            checksum: "567a77b9808f87c70e886d2a363758c6ba017637c11eb879c12c7b89da2a9df3"
        ),
    ]
)
