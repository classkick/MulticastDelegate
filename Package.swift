// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "MulticastDelegate",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v11),
        .macOS(.v10_13),
        .tvOS(.v11),
        .watchOS(.v4)
    ],
    products: [
        .library(
            name: "MulticastDelegate",
            targets: ["MulticastDelegate"]
        )
    ],
    targets: [
        // Clang (Objective-C) target that builds directly from the original source directory
        .target(
            name: "MulticastDelegate",
            path: "MulticastDelegate",
            publicHeadersPath: ".",
            cSettings: [
                // No special settings required; keep placeholder for future per-platform tweaks
            ]
        ),
        .testTarget(
            name: "MulticastDelegateTests",
            dependencies: ["MulticastDelegate"],
            path: "Tests/MulticastDelegateTests",
            sources: ["EmptyTests.swift"],
            swiftSettings: []
        )
    ]
)




