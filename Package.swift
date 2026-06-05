// swift-tools-version:5.5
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
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-camera/MapplsCamera.xcframework-1.0.1.zip",
            checksum: "1aa1a88f6fc1967af750fd0e157673376e519c6c48d287e075ef141f23e50d76"
        )
    ]
)
