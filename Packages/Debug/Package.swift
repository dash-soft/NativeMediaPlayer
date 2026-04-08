// swift-tools-version: 6.3
// I require Swift 6.3 because manifest drift is dumb and avoidable.

import PackageDescription

// I define the Debug package and wire only the dependencies it actually needs.
let package = Package(
    name: "Debug",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose one library because this package is support code, not a theme park.
        .library(
            name: "Debug",
            targets: ["Debug"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities"),
        .package(path: "../LocalStorage"),
    ],
    targets: [
        // I keep the package layout obvious: one target for code, one for tests.
        .target(
            name: "Debug",
            dependencies: ["Entities", "LocalStorage"]
        ),
        .testTarget(
            name: "DebugTests",
            dependencies: ["Debug"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
