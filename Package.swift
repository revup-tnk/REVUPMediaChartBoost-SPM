// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "REVUPMediaChartBoost",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "REVUPMediaChartBoost",
            targets: ["REVUPMediaChartBoostTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/revup-tnk/REVUP-iOS-ChartBoost.git", exact: "1.1.0"),
    ],
    targets: [
        .target(
            name: "REVUPMediaChartBoostTarget",
            dependencies: [
                .target(name: "REVUPMediaChartBoost"),
                .product(name: "REVUPWithChartBoost", package: "REVUP-iOS-ChartBoost"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "REVUPMediaChartBoost",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.1.0/REVUPMediaChartBoost.zip",
            checksum: "acc434326da0ec6f4b43120ca4f85f58b25b3fb68a894aa5197889059fe5c28b"
        ),
    ]
)
