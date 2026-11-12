// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "HiveEventBroadcast",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "HiveEventBroadcast",
            targets: ["HiveEventBroadcast"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "HiveEventBroadcast",
            path: "HiveEventBroadcast.xcframework"
        ),
    ]
)
