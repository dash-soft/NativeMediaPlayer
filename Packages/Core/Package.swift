// swift-tools-version: 6.3
// I require Swift 6.3 because the umbrella package should not be fuzzy about its toolchain.

import PackageDescription

// I define the Core package and gather the app-facing modules in one place.
let package = Package(
    name: "Core",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose one library because Core exists to aggregate, not multiply entry points for no reason.
        .library(
            name: "Core",
            targets: ["Core"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities"),
        .package(path: "../Keychain"),
        .package(path: "../LocalStorage"),
        .package(path: "../Adapters"),
        .package(path: "../DesignSystem"),
        .package(path: "../Debug"),
    ],
    targets: [
        // I keep the umbrella target explicit so the app can depend on one module instead of six.
        .target(
            name: "Core",
            dependencies: [
                "Entities",
                "Keychain",
                "LocalStorage",
                "Adapters",
                "DesignSystem",
                "Debug",
            ]
        ),
        .testTarget(
            name: "CoreTests",
            dependencies: ["Core"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
