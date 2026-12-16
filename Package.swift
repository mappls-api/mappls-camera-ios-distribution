// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "MapplsCamera",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "MapplsCamera",
            targets: ["MapplsCameraWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/mappls-api/mappls-api-core-ios-distribution.git", from: "2.1.6"),
        .package(url: "https://github.com/mappls-api/mappls-api-kit-ios-distribution.git", from: "3.0.10"),
        .package(url: "https://github.com/mappls-api/mappls-map-ios-distribution.git", from: "7.0.1")
    ],
    targets: [
        .binaryTarget(
            name: "MapplsCamera",
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-camera/MapplsCamera.xcframework-1.0.2.zip",
            checksum: "4fe938fd21a21ce64d326b5a0d9c01e4264c32654ac2cb0d8d7cb315602e36ad"
        ),
        .target(
            name: "MapplsCameraWrapper",
            dependencies: [
                .target(name: "MapplsCamera"),
                .product(name: "MapplsAPICore", package: "mappls-api-core-ios-distribution"),
                .product(name: "MapplsAPIKit", package: "mappls-api-kit-ios-distribution"),
                .product(name: "MapplsMap", package: "mappls-map-ios-distribution")
            ],
            path: "Sources/MapplsCameraWrapper"
        )
    ]
)
