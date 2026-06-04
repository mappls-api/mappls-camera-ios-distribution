// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "MapplsCamera",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "MapplsCamera",
            targets: ["MapplsCamera"])
    ],
    dependencies: [
        
    ],
    targets: [
        .binaryTarget(
            name: "MapplsCamera",
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-camera/MapplsCamera.xcframework-1.0.0.zip",
            checksum: "fb4655e17c8a4a2644fd0d164a740dd7a93e409a3ebc40fd2697dc6fcc6e4436"
        )
    ]
)
