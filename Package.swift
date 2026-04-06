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
        .package(url: "https://github.com/revup-tnk/REVUP-iOS-ChartBoost.git", exact: "1.0.0"),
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
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/REVUPMediaChartBoost.zip",
            checksum: "18637dac3ae9b4b5e0b712246daca3e50938cd23c0cf9e6f6933a7d91f4d2a99"
        ),
    ]
)
