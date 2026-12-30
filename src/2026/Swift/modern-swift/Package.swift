// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "modern-swift",
    platforms: [
        .macOS(.v27),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.7.8"),
    ],
    targets: [
        .executableTarget(
            name: "modern_swift",
            dependencies: [
                .product(name: "BasicContainers", package: "swift-collections"),
            ],
            swiftSettings: [
                .enableExperimentalFeature("Cells"),
                .enableExperimentalFeature("RawLayout"),
            ],
        ),
    ]
)
