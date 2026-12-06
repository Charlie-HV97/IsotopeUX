// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "IsotopeUX",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "IsotopeUX",
            targets: ["IsotopeUX"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "IsotopeUX",
            url: "https://github.com/Charlie-HV97/IsotopeUX/releases/download/v1.1.0/IsotopeUX.xcframework.zip",
            checksum: "669e6f3578d11203c90aa1cd314c76236a041a438db3fff2d317ca40967dc84e"
        )
    ]
)
