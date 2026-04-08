// swift-tools-version: 6.3
// I require Swift 6.3 because the manifest should tell the truth about the toolchain.

import PackageDescription

// I define the Adapters package and keep the dependency graph honest.
let package = Package(
    name: "Adapters",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose one library because adapter boundaries should stay boring and clear.
        .library(
            name: "Adapters",
            targets: ["Adapters"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities"),
    ],
    targets: [
        // I keep production code and tests in separate targets like a civilized package.
        .target(
            name: "Adapters",
            dependencies: ["Entities"]
        ),
        .testTarget(
            name: "AdaptersTests",
            dependencies: ["Adapters"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
