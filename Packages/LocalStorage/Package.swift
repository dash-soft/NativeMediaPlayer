// swift-tools-version: 6.3
// I require Swift 6.3 because package metadata should be exact, not hand-wavy.

import PackageDescription

// I define the LocalStorage package and keep the manifest as plain as the persistence layer should be.
let package = Package(
    name: "LocalStorage",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose one library because storage glue does not need extra ceremony.
        .library(
            name: "LocalStorage",
            targets: ["LocalStorage"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities"),
    ],
    targets: [
        // I split the runtime target from the test target because that separation is not optional theater.
        .target(
            name: "LocalStorage",
            dependencies: ["Entities"]
        ),
        .testTarget(
            name: "LocalStorageTests",
            dependencies: ["LocalStorage"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
