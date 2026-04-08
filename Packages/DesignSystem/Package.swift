// swift-tools-version: 6.3
// I require Swift 6.3 because being vague about toolchains is how build pain starts.

import PackageDescription

// I define the DesignSystem package and keep the manifest painfully straightforward.
let package = Package(
    name: "DesignSystem",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose a single library because design tokens do not need a circus.
        .library(
            name: "DesignSystem",
            targets: ["DesignSystem"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities"),
    ],
    targets: [
        // I separate the shipped code from the tests because mixing them would be embarrassing.
        .target(
            name: "DesignSystem",
            dependencies: ["Entities"]
        ),
        .testTarget(
            name: "DesignSystemTests",
            dependencies: ["DesignSystem"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
