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
            targets: ["MapplsCamera"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MapplsCamera",
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-camera/MapplsCamera.xcframework-1.0.3.zip",
            checksum: "7faee360fe81fece259f452a65f686ef75833633b64e0786194e4d289e3050d3"
        )
    ]
)
