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
    dependencies: [
        .package(url: "https://github.com/vapor/vapor.git", from: "4.75.0"),
    ],
    targets: [
        .target(
            name: "OpenRuntimes",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
            ]
        ),
    ]
)
