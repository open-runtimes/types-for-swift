// swift-tools-version:5.8
import PackageDescription

let package = Package(
    name: "OpenRuntimes",
    platforms: [
        .macOS(.v10_15),
    ],
    products: [
        .library(
            name: "OpenRuntimes",
            targets: ["OpenRuntimes"]
        ),
    ],
    targets: [
        .target(
            name: "OpenRuntimes"
        ),
    ]
)
